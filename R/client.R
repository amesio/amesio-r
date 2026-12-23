# Copyright (c) Amesio <support@amesio.com>

#' @title Amesio API Client
#' @description HTTP client for communicating with the Amesio API.
#' @export
AmeClient <- R6::R6Class(
  "AmeClient",
  public = list(
    #' @field version SDK version string.
    version = "1.0.8",

    #' @description Create a new Client.
    #' @param endpoint Character. Base URL for the API.
    #' @param api_key Character or NULL. Workspace API key, sent as the X-API-Key header.
    #' @param access_token Character or NULL. An app's OAuth access token, sent as
    #'   "Authorization: Bearer <token>". Give one of api_key and access_token.
    #' @param headers List. Default headers to include in every request.
    #' @param timeout Numeric. Request timeout in seconds.
    #' @param max_retries Integer. Maximum number of retries for retryable errors.
    #' @param retry_base_delay Numeric. Base delay in seconds for exponential backoff.
    #' @param user_agent_products Character or NULL. Products that name what is built on
    #'   this SDK, each "name/version", sent in this order before amesio-r/<version> in
    #'   X-User-Agent. A malformed entry or one over 64 characters is dropped, and
    #'   only the first eight are kept.
    #' @param telemetry_disabled Logical. If TRUE, sends no X-User-Agent and ignores
    #'   user_agent_products. Setting the environment variable
    #'   AMESIO_TELEMETRY_DISABLED to 1 or true does the same. Headers passed in
    #'   headers are still sent.
    initialize = function(endpoint = "https://api.amesio.com", api_key = NULL, access_token = NULL, headers = list(), timeout = 30, max_retries = 3L, retry_base_delay = 0.5, user_agent_products = NULL, telemetry_disabled = FALSE) {
      if (!is.null(api_key) && !is.null(access_token)) {
        stop("amesio: give api_key or access_token, not both", call. = FALSE)
      }

      private$.endpoint <- endpoint
      private$.api_key <- api_key
      private$.timeout <- timeout
      private$.max_retries <- max_retries
      private$.retry_base_delay <- retry_base_delay
      private$.telemetry_disabled <- isTRUE(telemetry_disabled) || private$.telemetry_disabled_by_env()
      sdk_headers <- list()

      # The SDK names itself only in X-User-Agent and never sets User-Agent,
      # which stays httr2's own. Header names are case-insensitive, so a
      # caller's X-User-Agent in any case replaces the SDK's rather than being
      # sent beside it.
      if (!private$.telemetry_disabled) {
        private$.user_agent <- private$.build_user_agent(user_agent_products)
        sdk_headers <- list(
          "X-User-Agent" = private$.user_agent
        )
      }

      sdk_headers <- sdk_headers[!(tolower(names(sdk_headers)) %in% tolower(names(headers)))]
      private$.default_headers <- c(sdk_headers, headers)

      if (!is.null(api_key)) {
        private$.default_headers[["X-API-Key"]] <- api_key
      }

      if (!is.null(access_token)) {
        private$.default_headers[["Authorization"]] <- paste0("Bearer ", access_token)
      }
    },

    #' @description Send a command to the API with automatic retries.
    #' @param command An AmeCommand instance to execute.
    #' @param raise_on_error Logical. If TRUE, signals typed conditions on non-2xx responses.
    #' @param api_key Character or NULL. A workspace API key for this request only, sent as
    #'   X-API-Key in place of every credential the client carries. Every retry of the
    #'   request carries it; the client is unchanged.
    #' @param access_token Character or NULL. An OAuth access token for this request only,
    #'   sent as "Authorization: Bearer <token>" in place of every credential the client
    #'   carries. Give one of api_key and access_token: send stops with an error when both
    #'   are set, and sends nothing. Headers set on the command itself still win.
    #' @return A list with success, status_code, headers, and body.
    send = function(command, raise_on_error = TRUE, api_key = NULL, access_token = NULL) {
      if (!is.null(api_key) && !is.null(access_token)) {
        stop("amesio: give api_key or access_token, not both", call. = FALSE)
      }

      last_result <- NULL
      headers <- private$.headers_for_call(command, api_key, access_token)

      for (attempt in seq(0L, private$.max_retries)) {
        last_result <- command$send(private$.endpoint, headers, private$.timeout)

        if (isTRUE(last_result$success)) {
          return(last_result)
        }

        status <- as.integer(last_result$status_code)

        if (!private$.is_retryable(status) || attempt == private$.max_retries) {
          break
        }

        delay <- private$.retry_base_delay * (2 ^ attempt)
        Sys.sleep(delay)
      }

      if (isTRUE(raise_on_error) && !is.null(last_result) && !isTRUE(last_result$success)) {
        private$.raise_for_status(last_result)
      }

      last_result
    }
  ),
  private = list(
    .endpoint = NULL,
    .api_key = NULL,
    .default_headers = NULL,
    .user_agent = NULL,
    .telemetry_disabled = FALSE,
    .timeout = NULL,
    .max_retries = NULL,
    .retry_base_delay = NULL,

    # Whether AMESIO_TELEMETRY_DISABLED is 1 or true, in any case, spaces ignored.
    .telemetry_disabled_by_env = function() {
      tolower(trimws(Sys.getenv("AMESIO_TELEMETRY_DISABLED", unset = ""))) %in% c("1", "true")
    },

    # The caller's products, then the SDK, e.g.
    # my-crm-sync/2.1.0 amesio-r/1.2.3.
    .build_user_agent = function(products = NULL) {
      paste(c(private$.valid_products(products), paste0("amesio-r/", self$version)), collapse = " ")
    },

    # The well-formed entries of user_agent_products, in order, at most eight:
    # each one name/version, both halves RFC 9110 tokens, at most 64 characters.
    # A malformed or overlong entry is dropped rather than signalled: a library
    # that passes an undefined version must never break its users' requests.
    # useBytes keeps a string that is not valid UTF-8 from raising in grepl.
    .valid_products = function(products) {
      if (!is.character(products) && !is.list(products)) {
        return(character(0))
      }

      is_product <- function(product) {
        is.character(product) && length(product) == 1L && !is.na(product) &&
          nchar(product, type = "bytes") <= 64L &&
          grepl(
            "\\A[!#$%&'*+.^_`|~0-9A-Za-z-]+/[!#$%&'*+.^_`|~0-9A-Za-z-]+\\z",
            product,
            perl = TRUE,
            useBytes = TRUE
          )
      }

      valid <- as.character(unlist(Filter(is_product, as.list(products))))

      valid[seq_len(min(length(valid), 8L))]
    },

    # The default headers with a credential given to send in place of every
    # credential the client carries, from api_key, access_token or headers, in
    # any case. A header the command sets itself wins, so the credential is
    # left out when the command carries the same header. R copies on modify:
    # the client's own list never changes.
    .with_request_credential = function(headers, command, api_key, access_token) {
      if (is.null(api_key) && is.null(access_token)) {
        return(headers)
      }

      headers <- headers[!(tolower(names(headers)) %in% c("x-api-key", "authorization"))]
      command_names <- tolower(names(command$headers))

      if (!is.null(api_key) && !("x-api-key" %in% command_names)) {
        headers[["X-API-Key"]] <- api_key
      }

      if (!is.null(access_token) && !("authorization" %in% command_names)) {
        headers[["Authorization"]] <- paste0("Bearer ", access_token)
      }

      headers
    },

    # One Idempotency-Key per logical call, reused by every retry of it: a
    # retried POST or PATCH whose first attempt reached the server would
    # otherwise apply twice. A key the caller set on the command is kept.
    .headers_for_call = function(command, api_key = NULL, access_token = NULL) {
      headers <- private$.with_request_credential(private$.default_headers, command, api_key, access_token)

      if (!(toupper(command$method) %in% c("POST", "PATCH"))) {
        return(headers)
      }

      if ("idempotency-key" %in% tolower(names(command$headers))) {
        return(headers)
      }

      headers[["Idempotency-Key"]] <- uuid::UUIDgenerate()
      headers
    },

    .is_retryable = function(status_code) {
      status_code == 429L || status_code >= 500L
    },

    .raise_for_status = function(result) {
      status <- as.integer(result$status_code)
      if (status >= 200L && status < 300L) return(invisible(NULL))

      message <- ""
      if (is.list(result$body) && !is.null(result$body$message)) {
        message <- result$body$message
      }

      err <- error_from_status(status, message, result$body)
      stop(err)
    }
  )
)

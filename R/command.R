# Copyright (c) Amesio <support@amesio.com>

#' @title Base API Command
#' @description Encapsulates an API request with typed input and HTTP transport logic.
#' @export
AmeCommand <- R6::R6Class(
  "AmeCommand",
  public = list(
    #' @field path URL path template.
    path = NULL,
    #' @field method HTTP method.
    method = NULL,
    #' @field headers Request headers.
    headers = NULL,
    #' @field params Path parameters.
    params = NULL,
    #' @field query Query string parameters.
    query = NULL,
    #' @field body Request body.
    body = NULL,

    #' @description Create a new Command.
    #' @param path Character. URL path template.
    #' @param method Character. HTTP method.
    #' @param headers List. Request headers.
    #' @param params List. Path parameters (optional).
    #' @param query List. Query string parameters (optional).
    #' @param body Any. Request body (optional).
    initialize = function(path, method, headers = list(), params = NULL, query = NULL, body = NULL, ...) {
      self$path <- path
      self$method <- method
      self$headers <- headers
      self$params <- params
      self$query <- query
      self$body <- body
    },

    #' @description Execute the command against the API.
    #' @param endpoint Character. The base URL of the API.
    #' @param default_headers List. Default headers from the client.
    #' @param timeout Numeric or NULL. Seconds before the request is abandoned.
    #' @return A list with success, status_code, headers, and body.
    send = function(endpoint, default_headers = list(), timeout = NULL) {
      url <- paste0(endpoint, private$compile_path())

      req <- httr2::request(url)
      req <- httr2::req_method(req, toupper(self$method))

      if (!is.null(timeout)) {
        req <- httr2::req_timeout(req, timeout)
      }

      # Apply default headers
      all_headers <- c(default_headers, self$headers)
      if (length(all_headers) > 0) {
        req <- do.call(httr2::req_headers, c(list(req), all_headers))
      }

      # Apply query parameters
      if (!is.null(self$query)) {
        req <- do.call(httr2::req_url_query, c(list(req), self$query))
      }

      # Apply body
      if (!is.null(self$body)) {
        req <- httr2::req_body_json(req, self$body)
      }

      # Perform request (do not error on HTTP status)
      req <- httr2::req_error(req, is_error = function(resp) FALSE)
      resp <- httr2::req_perform(req)

      status <- httr2::resp_status(resp)
      success <- status >= 200 && status < 300

      resp_body <- tryCatch(
        httr2::resp_body_json(resp),
        error = function(e) NULL
      )

      list(
        success = success,
        status_code = as.character(status),
        headers = httr2::resp_headers(resp),
        body = resp_body
      )
    }
  ),
  private = list(
    compile_path = function() {
      if (is.null(self$params)) {
        return(self$path)
      }

      # Each value is one path segment: "/", "?" and "#" must not reshape the URL.
      compiled <- self$path
      for (key in names(self$params)) {
        placeholder <- paste0("{", key, "}")
        value <- utils::URLencode(as.character(self$params[[key]]), reserved = TRUE)
        compiled <- gsub(placeholder, value, compiled, fixed = TRUE)
      }
      compiled
    }
  )
)

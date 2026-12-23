# Copyright (c) Amesio <support@amesio.com>

#' @title Amesio API Error Conditions
#' @description Typed error condition classes for the Amesio API.
#' @name amesio-errors

#' Create an Amesio API error condition.
#'
#' @param message Character. Human-readable error message.
#' @param status_code Integer. HTTP status code.
#' @param body Any. Raw response body.
#' @param class Character. Additional condition class.
#' @return A condition object.
#' @export
amesio_error <- function(message = "", status_code = 0L, body = NULL, class = NULL) {
  structure(
    class = c(class, "amesio_error", "error", "condition"),
    list(message = message, status_code = status_code, body = body)
  )
}

#' @describeIn amesio-errors Raised when the request input is invalid (400).
#' @export
validation_error <- function(message = "", status_code = 400L, body = NULL) {
  amesio_error(message, status_code, body, class = "validation_error")
}

#' @describeIn amesio-errors Raised when authentication fails (401).
#' @export
unauthorized_error <- function(message = "", status_code = 401L, body = NULL) {
  amesio_error(message, status_code, body, class = "unauthorized_error")
}

#' @describeIn amesio-errors Raised when the user lacks permission (403).
#' @export
forbidden_error <- function(message = "", status_code = 403L, body = NULL) {
  amesio_error(message, status_code, body, class = "forbidden_error")
}

#' @describeIn amesio-errors Raised when the resource is not found (404).
#' @export
not_found_error <- function(message = "", status_code = 404L, body = NULL) {
  amesio_error(message, status_code, body, class = "not_found_error")
}

#' @describeIn amesio-errors Raised when a resource conflict occurs (409).
#' @export
conflict_error <- function(message = "", status_code = 409L, body = NULL) {
  amesio_error(message, status_code, body, class = "conflict_error")
}

#' @describeIn amesio-errors Raised when the rate limit is exceeded (429).
#' @export
rate_limit_error <- function(message = "", status_code = 429L, body = NULL) {
  amesio_error(message, status_code, body, class = "rate_limit_error")
}

#' @describeIn amesio-errors Raised when the server encounters an error (5xx).
#' @export
server_error <- function(message = "", status_code = 500L, body = NULL) {
  amesio_error(message, status_code, body, class = "server_error")
}

#' Create a typed error from a status code.
#'
#' @param status_code Integer. HTTP status code.
#' @param message Character. Error message.
#' @param body Any. Response body.
#' @return A condition object.
#' @export
error_from_status <- function(status_code, message = "", body = NULL) {
  switch(as.character(status_code),
    "400" = validation_error(message, status_code, body),
    "401" = unauthorized_error(message, status_code, body),
    "403" = forbidden_error(message, status_code, body),
    "404" = not_found_error(message, status_code, body),
    "409" = conflict_error(message, status_code, body),
    "429" = rate_limit_error(message, status_code, body),
    {
      if (status_code >= 500L) {
        server_error(message, status_code, body)
      } else {
        amesio_error(message, status_code, body)
      }
    }
  )
}

# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1EventsCreateEventCommand
#' @description Create a new calendar event.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.events.createEvent
#' @export
AmeClientV1EventsCreateEventCommand <- R6::R6Class(
  "AmeClientV1EventsCreateEventCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1EventsCreateEventCommand.
    #' @param params List. Path parameters.
    #' @param query List. Query string parameters (optional).
    #' @param body Any. Request body (optional).
    #' @param headers List. Extra request headers (optional).
    #' @param ... Ignored.
    initialize = function(
      params = NULL,
      query = NULL,
      body = NULL,
      headers = list(),
      ...
    ) {
      super$initialize(
        path = "/v1/events",
        method = "post",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

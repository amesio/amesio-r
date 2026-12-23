# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1AppsUpdateAddedEventCommand
#' @description Change an event the app added.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.apps.updateAddedEvent
#' @export
AmeClientV1AppsUpdateAddedEventCommand <- R6::R6Class(
  "AmeClientV1AppsUpdateAddedEventCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1AppsUpdateAddedEventCommand.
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
        path = "/v1/apps/added-events/{externalRef}",
        method = "patch",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

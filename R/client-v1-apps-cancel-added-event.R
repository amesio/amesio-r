# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1AppsCancelAddedEventCommand
#' @description Cancel an event the app added.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.apps.cancelAddedEvent
#' @export
AmeClientV1AppsCancelAddedEventCommand <- R6::R6Class(
  "AmeClientV1AppsCancelAddedEventCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1AppsCancelAddedEventCommand.
    #' @param params List. Path parameters.
    #' @param query List. Query string parameters (optional).
    #' @param headers List. Extra request headers (optional).
    #' @param ... Ignored.
    initialize = function(
      params = NULL,
      query = NULL,
      headers = list(),
      ...
    ) {
      super$initialize(
        path = "/v1/apps/added-events/{externalRef}",
        method = "delete",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

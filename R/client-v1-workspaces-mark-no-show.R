# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesMarkNoShowCommand
#' @description Mark a booking as no-show.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.markNoShow
#' @export
AmeClientV1WorkspacesMarkNoShowCommand <- R6::R6Class(
  "AmeClientV1WorkspacesMarkNoShowCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesMarkNoShowCommand.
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
        path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/no-show",
        method = "post",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

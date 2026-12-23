# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesCreateBookingCommand
#' @description Book a service for a client.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.createWorkspaceBooking
#' @export
AmeClientV1WorkspacesCreateBookingCommand <- R6::R6Class(
  "AmeClientV1WorkspacesCreateBookingCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesCreateBookingCommand.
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
        path = "/v1/workspaces/{workspaceId}/bookings",
        method = "post",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

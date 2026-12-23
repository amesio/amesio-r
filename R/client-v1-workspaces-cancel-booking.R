# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesCancelBookingCommand
#' @description Cancel a booking of the workspace.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.cancelWorkspaceBooking
#' @export
AmeClientV1WorkspacesCancelBookingCommand <- R6::R6Class(
  "AmeClientV1WorkspacesCancelBookingCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesCancelBookingCommand.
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
        path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/cancel",
        method = "post",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

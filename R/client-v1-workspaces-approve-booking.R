# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesApproveBookingCommand
#' @description Approve a workspace booking.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.approveBooking
#' @export
AmeClientV1WorkspacesApproveBookingCommand <- R6::R6Class(
  "AmeClientV1WorkspacesApproveBookingCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesApproveBookingCommand.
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
        path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/approve",
        method = "post",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

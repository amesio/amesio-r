# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesRescheduleBookingCommand
#' @description Move a booking to a new range.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.rescheduleBooking
#' @export
AmeClientV1WorkspacesRescheduleBookingCommand <- R6::R6Class(
  "AmeClientV1WorkspacesRescheduleBookingCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesRescheduleBookingCommand.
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
        path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/reschedule",
        method = "post",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

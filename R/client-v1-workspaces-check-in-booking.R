# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesCheckInBookingCommand
#' @description Check a booking in at the front desk.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.checkInBooking
#' @export
AmeClientV1WorkspacesCheckInBookingCommand <- R6::R6Class(
  "AmeClientV1WorkspacesCheckInBookingCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesCheckInBookingCommand.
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
        path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/check-in",
        method = "post",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

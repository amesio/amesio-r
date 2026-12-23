# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesReadBookingTimelineCommand
#' @description Read the history of a booking.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readBookingTimeline
#' @export
AmeClientV1WorkspacesReadBookingTimelineCommand <- R6::R6Class(
  "AmeClientV1WorkspacesReadBookingTimelineCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesReadBookingTimelineCommand.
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
        path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/timeline",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

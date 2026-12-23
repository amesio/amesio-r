# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesReadWorkspaceBookingCommand
#' @description Read one booking of a workspace by ID.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceBooking
#' @export
AmeClientV1WorkspacesReadWorkspaceBookingCommand <- R6::R6Class(
  "AmeClientV1WorkspacesReadWorkspaceBookingCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesReadWorkspaceBookingCommand.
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
        path = "/v1/workspaces/{workspaceId}/bookings/{bookingId}",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

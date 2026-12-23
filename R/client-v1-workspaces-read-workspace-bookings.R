# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesReadWorkspaceBookingsCommand
#' @description List bookings for a workspace (paginated).
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceBookings
#' @export
AmeClientV1WorkspacesReadWorkspaceBookingsCommand <- R6::R6Class(
  "AmeClientV1WorkspacesReadWorkspaceBookingsCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesReadWorkspaceBookingsCommand.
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
        path = "/v1/workspaces/{workspaceId}/bookings",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

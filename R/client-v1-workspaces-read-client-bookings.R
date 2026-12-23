# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesReadClientBookingsCommand
#' @description List a client's bookings.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceClientBookings
#' @export
AmeClientV1WorkspacesReadClientBookingsCommand <- R6::R6Class(
  "AmeClientV1WorkspacesReadClientBookingsCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesReadClientBookingsCommand.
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
        path = "/v1/workspaces/{workspaceId}/clients/{clientId}/bookings",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

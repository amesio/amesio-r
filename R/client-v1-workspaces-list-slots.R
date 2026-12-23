# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesListSlotsCommand
#' @description List the times a service can be booked.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceSlots
#' @export
AmeClientV1WorkspacesListSlotsCommand <- R6::R6Class(
  "AmeClientV1WorkspacesListSlotsCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesListSlotsCommand.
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
        path = "/v1/workspaces/{workspaceId}/slots",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

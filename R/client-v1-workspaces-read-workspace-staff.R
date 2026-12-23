# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesReadWorkspaceStaffCommand
#' @description List the members of a workspace.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceStaff
#' @export
AmeClientV1WorkspacesReadWorkspaceStaffCommand <- R6::R6Class(
  "AmeClientV1WorkspacesReadWorkspaceStaffCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesReadWorkspaceStaffCommand.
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
        path = "/v1/workspaces/{workspaceId}/staff",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

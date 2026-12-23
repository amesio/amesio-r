# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesReadOneCommand
#' @description Read a single workspace.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.getWorkspace
#' @export
AmeClientV1WorkspacesReadOneCommand <- R6::R6Class(
  "AmeClientV1WorkspacesReadOneCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesReadOneCommand.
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
        path = "/v1/workspaces/{workspaceId}",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

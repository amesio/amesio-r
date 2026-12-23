# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesReadClientCommand
#' @description Read a workspace client by ID.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceClient
#' @export
AmeClientV1WorkspacesReadClientCommand <- R6::R6Class(
  "AmeClientV1WorkspacesReadClientCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesReadClientCommand.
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
        path = "/v1/workspaces/{workspaceId}/clients/{clientId}",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

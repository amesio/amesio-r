# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesCreateClientCommand
#' @description Create a workspace client.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.createWorkspaceClient
#' @export
AmeClientV1WorkspacesCreateClientCommand <- R6::R6Class(
  "AmeClientV1WorkspacesCreateClientCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesCreateClientCommand.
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
        path = "/v1/workspaces/{workspaceId}/clients",
        method = "post",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

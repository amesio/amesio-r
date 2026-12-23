# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesArchiveClientCommand
#' @description Archive a client.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.archiveClient
#' @export
AmeClientV1WorkspacesArchiveClientCommand <- R6::R6Class(
  "AmeClientV1WorkspacesArchiveClientCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesArchiveClientCommand.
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
        method = "delete",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

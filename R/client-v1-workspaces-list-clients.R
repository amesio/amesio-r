# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesListClientsCommand
#' @description List workspace clients.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceClients
#' @export
AmeClientV1WorkspacesListClientsCommand <- R6::R6Class(
  "AmeClientV1WorkspacesListClientsCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesListClientsCommand.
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
        path = "/v1/workspaces/{workspaceId}/clients",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

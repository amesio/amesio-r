# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesUpsertClientCommand
#' @description Find a client by email, phone or external reference, and fill it or create it.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.upsertWorkspaceClient
#' @export
AmeClientV1WorkspacesUpsertClientCommand <- R6::R6Class(
  "AmeClientV1WorkspacesUpsertClientCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesUpsertClientCommand.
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
        path = "/v1/workspaces/{workspaceId}/clients/upsert",
        method = "post",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

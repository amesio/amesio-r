# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesListServiceTypesCommand
#' @description List workspace service types.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listServiceTypes
#' @export
AmeClientV1WorkspacesListServiceTypesCommand <- R6::R6Class(
  "AmeClientV1WorkspacesListServiceTypesCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesListServiceTypesCommand.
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
        path = "/v1/workspaces/{workspaceId}/service-types",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

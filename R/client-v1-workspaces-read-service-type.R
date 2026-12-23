# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WorkspacesReadServiceTypeCommand
#' @description Read one service.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readServiceType
#' @export
AmeClientV1WorkspacesReadServiceTypeCommand <- R6::R6Class(
  "AmeClientV1WorkspacesReadServiceTypeCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WorkspacesReadServiceTypeCommand.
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
        path = "/v1/workspaces/{workspaceId}/service-types/{serviceTypeId}",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

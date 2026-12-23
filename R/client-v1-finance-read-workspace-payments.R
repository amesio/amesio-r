# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1FinanceReadWorkspacePaymentsCommand
#' @description List a workspace's payments (paginated).
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.finance.listWorkspacePayments
#' @export
AmeClientV1FinanceReadWorkspacePaymentsCommand <- R6::R6Class(
  "AmeClientV1FinanceReadWorkspacePaymentsCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1FinanceReadWorkspacePaymentsCommand.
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
        path = "/v1/workspaces/{workspaceId}/payments",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

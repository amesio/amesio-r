# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1FinanceReadInvoiceSummariesCommand
#' @description List a workspace's invoices without the payer (paginated).
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.finance.listWorkspaceInvoiceSummaries
#' @export
AmeClientV1FinanceReadInvoiceSummariesCommand <- R6::R6Class(
  "AmeClientV1FinanceReadInvoiceSummariesCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1FinanceReadInvoiceSummariesCommand.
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
        path = "/v1/workspaces/{workspaceId}/invoice-summaries",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

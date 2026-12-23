# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1FinanceReadInvoiceSummaryCommand
#' @description Get one workspace invoice without the payer.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.finance.getWorkspaceInvoiceSummary
#' @export
AmeClientV1FinanceReadInvoiceSummaryCommand <- R6::R6Class(
  "AmeClientV1FinanceReadInvoiceSummaryCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1FinanceReadInvoiceSummaryCommand.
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
        path = "/v1/workspaces/{workspaceId}/invoice-summaries/{invoiceId}",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

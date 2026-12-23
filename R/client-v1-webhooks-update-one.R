# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WebhooksUpdateOneCommand
#' @description Partial update of a webhook subscription.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.updateWebhookSubscription
#' @export
AmeClientV1WebhooksUpdateOneCommand <- R6::R6Class(
  "AmeClientV1WebhooksUpdateOneCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WebhooksUpdateOneCommand.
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
        path = "/v1/integrations/webhooks/{webhookId}",
        method = "patch",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

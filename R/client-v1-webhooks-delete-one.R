# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WebhooksDeleteOneCommand
#' @description Delete a webhook subscription.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.deleteWebhookSubscription
#' @export
AmeClientV1WebhooksDeleteOneCommand <- R6::R6Class(
  "AmeClientV1WebhooksDeleteOneCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WebhooksDeleteOneCommand.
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
        path = "/v1/integrations/webhooks/{webhookId}",
        method = "delete",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

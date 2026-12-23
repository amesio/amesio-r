# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WebhooksTestOneCommand
#' @description Send a test delivery to a webhook subscription.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.testWebhookSubscription
#' @export
AmeClientV1WebhooksTestOneCommand <- R6::R6Class(
  "AmeClientV1WebhooksTestOneCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WebhooksTestOneCommand.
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
        path = "/v1/integrations/webhooks/{webhookId}/test",
        method = "post",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

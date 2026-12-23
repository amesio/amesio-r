# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WebhooksReadOneCommand
#' @description Get a webhook subscription by ID.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.getWebhookSubscription
#' @export
AmeClientV1WebhooksReadOneCommand <- R6::R6Class(
  "AmeClientV1WebhooksReadOneCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WebhooksReadOneCommand.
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
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

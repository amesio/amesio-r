# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WebhooksRotateSecretCommand
#' @description Rotate the signing secret of a webhook subscription.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.rotateWebhookSecret
#' @export
AmeClientV1WebhooksRotateSecretCommand <- R6::R6Class(
  "AmeClientV1WebhooksRotateSecretCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WebhooksRotateSecretCommand.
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
        path = "/v1/integrations/webhooks/{webhookId}/rotate-secret",
        method = "post",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

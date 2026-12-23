# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WebhooksReadManyCommand
#' @description List all webhook subscriptions.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.listWebhookSubscriptions
#' @export
AmeClientV1WebhooksReadManyCommand <- R6::R6Class(
  "AmeClientV1WebhooksReadManyCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WebhooksReadManyCommand.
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
        path = "/v1/integrations/webhooks",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

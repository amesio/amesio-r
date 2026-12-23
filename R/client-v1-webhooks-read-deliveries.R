# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WebhooksReadDeliveriesCommand
#' @description List the delivery history of a webhook subscription (paginated).
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.listWebhookDeliveries
#' @export
AmeClientV1WebhooksReadDeliveriesCommand <- R6::R6Class(
  "AmeClientV1WebhooksReadDeliveriesCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WebhooksReadDeliveriesCommand.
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
        path = "/v1/integrations/webhooks/{webhookId}/deliveries",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

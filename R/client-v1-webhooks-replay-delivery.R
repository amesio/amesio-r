# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1WebhooksReplayDeliveryCommand
#' @description Send a past delivery to the subscription again.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.replayWebhookDelivery
#' @export
AmeClientV1WebhooksReplayDeliveryCommand <- R6::R6Class(
  "AmeClientV1WebhooksReplayDeliveryCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1WebhooksReplayDeliveryCommand.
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
        path = "/v1/integrations/webhooks/{webhookId}/deliveries/{deliveryId}/replay",
        method = "post",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

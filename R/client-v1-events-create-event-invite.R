# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1EventsCreateEventInviteCommand
#' @description Invite a user to an event.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.events.createEventInvite
#' @export
AmeClientV1EventsCreateEventInviteCommand <- R6::R6Class(
  "AmeClientV1EventsCreateEventInviteCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1EventsCreateEventInviteCommand.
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
        path = "/v1/events/{eventId}/invites",
        method = "post",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1StaffUpsertTimeOffCommand
#' @description Write a staff member's time off under the app's own reference.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.staff.upsertStaffTimeOff
#' @export
AmeClientV1StaffUpsertTimeOffCommand <- R6::R6Class(
  "AmeClientV1StaffUpsertTimeOffCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1StaffUpsertTimeOffCommand.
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
        path = "/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}",
        method = "put",
        params = params,
        query = query,
        body = body,
        headers = headers
      )
    }
  )
)

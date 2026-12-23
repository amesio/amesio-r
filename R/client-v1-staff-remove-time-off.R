# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1StaffRemoveTimeOffCommand
#' @description Withdraw time off the app wrote.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.staff.removeStaffTimeOff
#' @export
AmeClientV1StaffRemoveTimeOffCommand <- R6::R6Class(
  "AmeClientV1StaffRemoveTimeOffCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1StaffRemoveTimeOffCommand.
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
        path = "/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}",
        method = "delete",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

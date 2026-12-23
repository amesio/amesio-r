# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1StaffReadTimeOffCommand
#' @description List the time off the calling app wrote.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.staff.listStaffTimeOff
#' @export
AmeClientV1StaffReadTimeOffCommand <- R6::R6Class(
  "AmeClientV1StaffReadTimeOffCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1StaffReadTimeOffCommand.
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
        path = "/v1/workspaces/{workspaceId}/staff/time-off",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

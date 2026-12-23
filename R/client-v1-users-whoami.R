# Copyright (c) Amesio <support@amesio.com>

#' @title AmeClientV1UsersWhoamiCommand
#' @description Get the authenticated user identity.
#' @details See: https://amesio.com/business/docs/api/operation/client.v1.users.whoAmI
#' @export
AmeClientV1UsersWhoamiCommand <- R6::R6Class(
  "AmeClientV1UsersWhoamiCommand",
  inherit = AmeCommand,
  public = list(
    #' @description Create a new AmeClientV1UsersWhoamiCommand.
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
        path = "/v1/auth/whoami",
        method = "get",
        params = params,
        query = query,
        headers = headers
      )
    }
  )
)

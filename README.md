# Amesio

Official Amesio R SDK.

📖 **[Documentation](https://amesio.com/business/docs/sdks/r)** · 📦 **[Source](https://github.com/amesio/amesio-r)**

## Install

The package is not on CRAN; install it from its repository:

```r
pak::pak("amesio/amesio-r")
```

## Supported runtimes

R 4.1.0 or later (`DESCRIPTION`).

## Quick start

Each API operation is an R6 class. Build the command with its `params`, `query` and `body`, and send it with a client.

```r
library(amesio)

client <- AmeClient$new(api_key = Sys.getenv("AMESIO_API_KEY"))

command <- AmeClientV1WorkspacesReadWorkspaceBookingsCommand$new(
  params = list(workspaceId = "<workspace-id>"),
  query = list(limit = 25)
)

result <- client$send(command)

for (booking in result$body$items) {
  print(booking$id)
}
```

## Authentication

| Argument | Sent as | For |
|---|---|---|
| `api_key` | `X-API-Key: <key>` | Server-side code acting for your own workspace. Never ship a key to a browser or an app. |
| `access_token` | `Authorization: Bearer <token>` | An app's OAuth access token, for workspaces and people who installed it. |

Give one of the two. An API key cannot book, move or cancel a booking, charge, or add a client: those take an app's access token. `endpoint` defaults to `https://api.amesio.com`; `headers`, `timeout` (seconds, default 30), `max_retries` (default 3) and `retry_base_delay` (seconds, default 0.5) are optional.

To use another credential for one request, give it to `send`:

```r
result <- client$send(command, access_token = "<user-access-token>")
```

A credential given to `send` (`api_key` or `access_token`, not both) replaces the client's for that request only.

## Errors

`client$send()` signals a condition on a non-2xx answer, after retrying a 429 or 5xx: `validation_error` (400), `unauthorized_error` (401), `forbidden_error` (403), `not_found_error` (404), `conflict_error` (409), `rate_limit_error` (429), `server_error` (5xx), each also of class `amesio_error`. Each carries `message`, `status_code` and `body`, the error envelope with `code` and, when the API names a specific reason, `details$code`.

```r
tryCatch(
  client$send(command),
  not_found_error = function(err) message("Not found"),
  amesio_error = function(err) message(err$status_code, ": ", err$message)
)
```

`client$send(command, raise_on_error = FALSE)` returns the failed result instead. A request that gets no answer at all (DNS, refused connection, timeout) signals httr2's own `httr2_failure` error.

## Pagination

A list answers `list(items = ..., nextCursor = ...)`. Send the same command again with `query$cursor` set to `nextCursor`; when `nextCursor` is `NULL`, there is no next page.

```r
cursor <- NULL

repeat {
  page <- client$send(AmeClientV1WorkspacesReadWorkspaceBookingsCommand$new(
    params = list(workspaceId = "<workspace-id>"),
    query = list(limit = 100, cursor = cursor)
  ))

  for (booking in page$body$items) {
    print(booking$id)
  }

  cursor <- page$body$nextCursor

  if (is.null(cursor)) {
    break
  }
}
```

For every operation, its scope and its parameters, see the [API reference](https://amesio.com/business/docs/api). `?amesio-commands` lists the command classes.

## Telemetry

Every request this SDK sends carries an `X-User-Agent` header naming the SDK and its version, for example
`amesio-r/1.0.0`. Nothing else about the
machine it runs on is collected: never host names, internal IP addresses, directory paths, environment variables,
installed package lists, the language or runtime version, the operating system or the user.

Amesio uses this header only for maintaining API compatibility, debugging, and planning SDK deprecations. It keeps
only aggregate counts per software name and version, never stored with your account, API key or IP address. See the
[Privacy Policy](https://amesio.com/legal/privacy).

To turn it off, pass `telemetry_disabled = TRUE` when you create the client, or set the environment variable
`AMESIO_TELEMETRY_DISABLED=1`.

For example:

```r
client <- AmeClient$new(
  api_key = Sys.getenv("AMESIO_API_KEY"),
  telemetry_disabled = TRUE
)
```

## License

[Apache 2.0](https://github.com/amesio/amesio-r/blob/main/LICENSE)

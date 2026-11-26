---
name: natorix-http-graphql-engine
description: Build or modify the Dio HTTP/GraphQL execution engine, {{variable}} environment interpolation, multipart FormData file uploads, latency/size interceptors, SSL bypass toggles, or cURL import/export. Use whenever changing network requests, response parsing, or cURL conversion.
---

# HTTP, GraphQL, Multipart & Interpolation Engine

## Pre-Flight Interpolation (`lib/core/utils/env_interpolator.dart`)

- Resolve all enabled `{{variable}}` placeholders from the active `Environment` across the URL, enabled headers, enabled query params, auth credentials, raw/JSON body, and GraphQL variables _immediately before_ sending.
- Never overwrite raw `{{variable}}` tokens inside saved `ApiRequests` records.

## Request Execution (`lib/core/network/dio_client.dart`)

1. **GraphQL Mode (`protocol == 'graphql'`):**
   - Enforce HTTP `POST` and `Content-Type: application/json`.
   - Parse the interpolated `graphqlVariablesJson` into a JSON map (defaulting to `{}` if blank) and send `{"query": resolvedQuery, "variables": parsedVariables}`.
   - Inspect the JSON response: if HTTP status is `2xx` but a non-empty top-level `errors` array exists, set the Natorix mascot state to `clientError`.
2. **Multipart Form-Data (`bodyType == 'formData'`):**
   - Build a Dio `FormData` object from enabled rows: attach `Text` rows as standard fields and `File` rows via `MultipartFile.fromFile(filePath, filename: basename)` (skipping gracefully with a clear validation message if a file path is missing).
3. **Network Controls & Telemetry:**
   - Apply user settings for timeout duration, redirect following, custom default `User-Agent`, and optional self-signed SSL certificate bypass (`onHttpClientCreate` / `createHttpClient`).
   - Record exact round-trip latency (`ms`), response byte size, resolved request headers, and response headers into `RequestHistory`.

## cURL Converter (`lib/core/network/curl_converter.dart`)

- Support bidirectional conversion: parse pasted `curl` commands (extracting `-X`, URL, `-H`, `-u`, `-d`/`--data-raw`, and `-F` form fields, auto-detecting GraphQL payloads) and export any saved or active Natorix request as a clean, copyable `curl` command.

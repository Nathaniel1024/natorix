---
name: natorix-drift-crud
description: Create or modify Drift SQLite tables, DAOs, JSON serialization for headers, query params, multipart form fields, environment variables, custom presets, or Postman-style starter collection templates in Natorix. Use whenever changing database schemas, persistence, template seeding, or JSON backup/restore.
---

# Drift Database, Key-Value Serialization & Starter Templates

## Schema & Storage Rules

1. **Normalized Tables (`lib/core/database/tables/`):**
   - `Collections`: `id`, `name`, `description`, `iconName`, `colorHex`, `sortOrder`, `createdAt`.
   - `ApiRequests`: `id`, `collectionId`, `name`, `protocol` (`'http'` | `'graphql'`), `method`, `url`, `headersJson`, `queryParamsJson`, `bodyType` (`none`, `json`, `graphql`, `formData`, `xWwwFormUrlencoded`, `raw`), `rawSubType` (`text`, `xml`, `html`, `javascript`), `bodyContent`, `graphqlVariablesJson`, `formFieldsJson`, `authType`, `authConfigJson`, `sortOrder`, `updatedAt`.
   - `Environments`: `id`, `name`, `variablesJson`, `isActive`.
   - `CustomPresets`: `id`, `category` (`header` | `snippet` | `method`), `label`, `keyText`, `valueText`.
   - `RequestHistory`: `id`, `protocol`, `method`, `url`, `statusCode`, `latencyMs`, `responseSizeBytes`, `requestHeadersJson`, `responseHeadersJson`, `responseBody`, `executedAt`.
2. **Toggleable Key-Value JSON Arrays:**
   - Serialize headers, query parameters, and environment variables as JSON lists of `{id, key, value, enabled, ...}` so users can toggle rows on/off without deleting them.
   - Serialize `formFieldsJson` rows as `{id, key, value, filePath, fieldType, enabled}` where `fieldType` is `'text'` or `'file'`.
3. **Reactive DAOs:**
   - Expose `watchAll...()` `Stream` methods on DAOs and bind them via Riverpod `StreamProvider` so UI lists and open tabs update immediately.

## Starter Templates (`lib/features/collections/services/template_seeder.dart`)

- Keep template seeding idempotent so users can trigger **"New from Template"** anytime without duplicating existing folders:
  1. **HTTP / REST Basics:** `GET` (with toggleable query params), `POST` (JSON), `PUT`, `PATCH`, `DELETE`.
  2. **GraphQL Basics:** Parameterless query, parameterized query with `$code` variable, and schema introspection query (`https://countries.trevorblades.com/graphql`).
  3. **Auth & Headers Playground:** Bearer, Basic, API Key, and User-Agent inspection.
  4. **Form & Multipart Upload:** `x-www-form-urlencoded` and `multipart/form-data` (text + file field).
  5. **Localhost Dev Server:** Pre-wired for `http://10.0.2.2:8000/api` and `http://localhost:8000/api`.

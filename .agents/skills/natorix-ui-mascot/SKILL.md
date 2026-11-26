---
name: natorix-ui-mascot
description: Build or update Flutter UI screens, the Theme Studio, multi-tab request workspace, multi-format body editors (JSON, GraphQL, Form-Data, Raw), reusable Key-Value CRUD editors, or the Natorix CustomPainter owl mascot. Use whenever working on widgets, styling, keyboard toolbars, or mascot animations.
---

# Natorix UI, Body Editors & Owl Mascot Rules

## Dynamic Owl Mascot (`lib/core/widgets/natorix_mascot.dart`)

- Render purely with Flutter `CustomPainter` (zero image/Lottie assets) depicting a geometric cyber-owl wearing asymmetric `{` and `}` curly-brace glasses and a muted gold (`#DEC25C`) triangular beak.
- Bind `{ }` glasses and plumage accents to `Theme.of(context).colorScheme.primary`.
- Support 5 reactive states: `idle`, `loading`, `success` (`2xx` with no GraphQL `errors`), `clientError` (`4xx` or `200` containing a top-level GraphQL `errors` array), and `serverError` (`5xx` or timeout).

## Reusable CRUD Key-Value Editor (`lib/core/widgets/key_value_editor.dart`)

- Use this single component for Headers, Query Params, Form-Data fields, URL-Encoded fields, and Environment Variables.
- Every row must support: inline key/value editing, checkbox enable/disable toggle, duplicate action, drag-to-reorder, and swipe-to-delete.
- Maintain live two-way sync between the URL input bar and Query Parameter rows.

## Multi-Format Body & Mobile Ergonomics

1. **Body Modes (`lib/features/request_builder/widgets/body_editor_tab.dart`):**
   - `none`: Empty state.
   - `json`: Syntax-highlighted editor + live validity badge + one-tap "Prettify JSON" button.
   - `graphql`: Split Query/Mutation editor + JSON Variables editor.
   - `formData`: Key-value rows where each row toggles between `Text` and `File` (picking files via `file_picker` and displaying filename + byte size).
   - `xWwwFormUrlencoded`: Standard toggleable key-value rows.
   - `raw`: Code editor with subtype selector (`Text`, `XML`, `HTML`, `JavaScript`) that auto-updates the request's `Content-Type` header (`text/plain`, `application/xml`, `text/html`, `application/javascript`).
2. **Keyboard Accessory Bar:** Render a scrollable quick-insert chip bar above the keyboard with context-aware symbols (`{{`, `}}`, `{`, `}`, `"`, `:`, `Bearer `, `application/json` in HTTP mode; `query `, `mutation `, `$`, `...on `, `{`, `}` in GraphQL mode, plus user-created `CustomPresets`).

# Natorix

## Header & Overview

Fast, customizable, offline-first mobile API client and endpoint inspector built with Flutter + Material 3.

Natorix is designed for request building, response inspection, and local-first persistence on mobile devices. The app uses a geometric cyber-owl mascot across request states: idle, loading (startup/request animation assets), success, client error, and server error.

## Key Features

### Multi-Tab Request Workspace
- Scrollable workspace tab bar with quick `+ New Tab` actions.
- Mobile-first layout:
  - Phones: single-column flow with segmented **Request / Response** switching.
  - Wider screens/tablets: split-pane request editor + response inspector.
- Bottom navigation workspace with dedicated **Workspace**, **Collections**, and **Settings** sections.

### HTTP, REST & GraphQL Support
- HTTP request builder with standard and extended verbs: `GET`, `POST`, `PUT`, `PATCH`, `DELETE`, `HEAD`, `OPTIONS`, `PURGE`, `PROPFIND`.
- Protocol switch between `http` and `graphql` modes.
- GraphQL editor split into **Query/Mutation** and **Variables JSON**.
- Automatic GraphQL payload packaging as JSON:
  - `{ "query": "...", "variables": { ... } }`
- GraphQL `errors` array detection contributes to client-error mood handling.

### Full CRUD Key-Value Editors
- Shared key-value editor for headers/query params/environment variables with:
  - inline add/edit,
  - enabled/disabled checkbox toggle,
  - reorder support,
  - swipe-to-delete, and
  - clipboard copy helpers.
- Query Params ↔ URL synchronization in both directions.
- Form editors support:
  - `multipart/form-data` with `Text` and `File` field types (`file_picker`),
  - `application/x-www-form-urlencoded` text fields.
- Environment variable interpolation via `{{variable}}` in URL, headers, body, GraphQL variables, and form payload values.
- Note: row-level **duplicate** actions are not currently implemented.

### Multi-Format Body & Response Inspector
- Body modes: `none`, `json`, `graphql`, `formData`, `xWwwFormUrlencoded`, `raw`.
- Raw subtypes: `text`, `xml`, `html`, `javascript` (content-type helpers included).
- JSON request body tools: one-tap **Prettify JSON** and validity badge.
- Response inspector includes:
  - status, latency (`ms`), and payload size (`KB`) chips,
  - tabs for **Pretty**, **Raw**, **Response Headers**, and **Request Sent**,
  - copy-to-clipboard actions.
- Built-in bidirectional **cURL Import & Export** dialogs.
- Note: response syntax highlighting, collapsible JSON tree view, and response search are not yet implemented in the current UI.

### Starter Collection Templates
One-tap seeded template catalog:
- **HTTP / REST Basics**
- **GraphQL Basics**
- **Auth & Headers Playground**
- **Form & Multipart Upload**
- **Localhost Dev Server**
- Plus: **Blank Custom Collection**

### Interactive Request History
- Every executed request is stored locally with method, URL, status, latency, headers, request body, and response body.
- Tap a history item to restore it into a new workspace tab.
- Save an ad-hoc history entry into a collection.
- Includes multi-select and bulk delete for recent history entries.

### Theme Studio & Customization
- Brand palette foundations:
  - Cyber Teal `#17C3B2`
  - Deep Indigo Slate `#343A5F`
  - Muted Gold `#DEC25C`
- Modes and styling:
  - Light Mode
  - Dark Mode
  - Pure AMOLED Black `#000000`
  - Optional `ColorScheme.fromSeed` override
- Editor/network personalization:
  - font size,
  - line wrapping,
  - timeout,
  - redirect handling,
  - SSL verification toggle,
  - default user-agent,
  - mascot animations toggle.
- Data controls:
  - environment CRUD,
  - JSON backup export/import,
  - **About this app** dialog (version/build + credits).
- Custom presets are persisted in Drift (`customPresets`) and included in backup/restore payloads; a dedicated preset management screen is not currently exposed.

## Tech Stack & Folder Structure

### Core packages
- `flutter_riverpod`
- `drift`
- `dio`
- `file_picker`
- `shared_preferences`
- `package_info_plus`
- `intl`

### Project tree (current)
```text
lib/
  main.dart
  core/
    database/
      app_database.dart
      app_database.g.dart
      database_provider.dart
    models/
      key_value_item.dart
    network/
      curl_service.dart
      http_client_service.dart
      interpolation_engine.dart
    templates/
      template_provider.dart
      template_seeder_service.dart
    theme/
      app_theme.dart
      natorix_colors.dart
      theme_controller.dart
      theme_settings.dart
    widgets/
      key_value_crud_editor.dart
      natorix_mascot.dart
  features/
    collections/
      presentation/
        collections_panel.dart
        template_catalog_sheet.dart
    request_builder/
      application/
        request_draft.dart
        request_execution_controller.dart
      presentation/
        request_editor_screen.dart
    response_inspector/
      presentation/
        response_viewer.dart
    settings/
      presentation/
        settings_screen.dart
    workspace/
      application/
        active_tabs_provider.dart
        request_tab_controller.dart
      presentation/
        workspace_screen.dart

assets/
  icon/
    error.png
    loading.png
    natorix_icon.png
    natorix_startup.gif
    success.png
```

## Getting Started & Build Instructions

### Prerequisites
- Flutter SDK
- Dart SDK (bundled with Flutter)

### Setup
1. Install dependencies:
   ```bash
   flutter pub get
   ```
2. Generate Drift/build-runner outputs:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. Run the app:
   ```bash
   flutter run
   ```

### Android local development note
If you test local HTTP endpoints (for example `http://10.0.2.2` or `http://localhost` from emulator/device), ensure Android cleartext traffic is allowed in your manifest/network config (for many setups this means setting `usesCleartextTraffic="true"` in `android/app/src/main/AndroidManifest.xml`).

### build_runner troubleshooting
If Dart build hooks fail on your machine:
- retry with:
  ```bash
  dart run build_runner build --delete-conflicting-outputs --no-aot
  ```
- or pin/upgrade `build_runner` to a newer compatible line such as `^2.17.1`, then rerun generation.

## License & Trademarks

This project source code is licensed under the **Apache License 2.0**. See [`LICENSE`](LICENSE).

"Natorix" and the Natorix cyber-owl logo/mascot are trademarks of the author. These marks are not covered by the open-source code license for commercial endorsement, product naming, or rebranding of forks.

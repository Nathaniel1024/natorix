# Natorix — Project Instructions

## Core Stack & Architecture
- **App Name:** Natorix (Mobile HTTP & GraphQL API Client).
- **Framework:** Flutter (Dart, null-safe, Material 3).
- **State Management:** `flutter_riverpod` (`NotifierProvider`, `AsyncNotifierProvider`, `StreamProvider`). Never use `setState` for shared app state.
- **Database:** `drift` (SQLite) with `sqlite3_flutter_libs` and `path_provider`. All collections, requests, environments, presets, and history must persist offline.
- **Folder Layout:** Feature-first (`lib/core/` for database, network, theme, utils, and reusable widgets; `lib/features/` for workspace, collections, request_builder, response_inspector, environments, history, and settings).
- **Code Generation:** Run `dart run build_runner build --delete-conflicting-outputs` after creating or modifying any Drift table or DAO.

## Brand Palette & Theme Modes
- **Vibrant Cyber Teal (Primary):** `#17C3B2` (`Color(0xFF17C3B2)`) — use `#0C8A7B` for high-contrast light-mode accents.
- **Deep Indigo Slate (Brand Contrast):** `#343A5F` (`Color(0xFF343A5F)`).
- **Muted Gold/Yellow (Warnings/Auth):** `#DEC25C` (`Color(0xFFDEC25C)`).
- **Soft Slate Gray (Neutral Canvas):** `#D9DBE0` (`Color(0xFFD9DBE0)`).
- **Modes:** Support Light Mode, Dark Mode, Pure AMOLED Black (`#000000`), and live `ColorScheme.fromSeed` customization.
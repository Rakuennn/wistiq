Wistiq

A simple, fast flash card application.

Project Structure
lib/
├─ core/
│  ├─ constant/     # Project-wide constants (e.g., routes, colors)
│  ├─ resources/    # Accessors/mappers for asset paths & loaders (not the asset files)
│  ├─ utils/        # Reusable utility functions
│  └─ widgets/      # Shared/reusable UI widgets
└─ pages/           # Application screens (Home, Settings, Profile, etc.)

Details

core/
Shared building blocks and logic used across the app.

constant/ — Stores all constant values used in the project (e.g., routes, colors, feature flags).

resources/ — Centralized access to assets (images, icons, fonts) and related helpers. Does not store the actual asset files.

utils/ — Reusable helper/utility functions.

widgets/ — Shared widgets/UI components used in multiple screens.

pages/
Contains all the individual screens of the app.
Each page represents a distinct view (e.g., home_page, settings_page, profile_page).

Page-local widgets — Place widgets used only by a specific page inside that page’s folder (e.g., pages/review_page/widgets/…).

Naming Conventions

Folders & files: lower_snake_case

Examples: home_page.dart, flashcard_item.dart, app_router.dart

Classes / Enums / Extensions: PascalCase

Examples: FlashcardItem, AuthStatus, BuildContextX

Variables / Functions / Parameters / Arguments: lowerCamelCase

Examples: itemCount, loadDecks(), isDarkMode

Tests: end with _test.dart

Example: home_page_test.dart
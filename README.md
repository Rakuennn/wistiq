# Wistiq Project

A flash card Application

# 📁 Project Structure Overview

lib
 ├── core
 |   ├── constant
 |   ├── resources
 |   ├── utils
 |   └── widgets
 |
 └── pages

🧩 core/

Contains core components and shared logic used throughout the project.

constant/ — Stores all constant values used in the project (e.g., API keys, routes, colors, etc.).

resources/ — Handles access to various assets and resources (e.g., images, icons, fonts) but does not store the actual files themselves.

utils/ — Contains reusable utility functions that can be used across different parts of the app.

widgets/ — Stores shared widgets or UI components that are reused in multiple screens.

📄 pages/

Contains all the individual screens or pages of the application.
Each page represents a distinct view or section of the app (e.g., Home, Settings, Profile).

widgets/ — in each page use for only in the page.

## Naming Convention

Folder / File: lower_snake_case

Class / Enum / Extension: PascalCase

Variable / Function / Parameter / Argument: lowerCamelCase
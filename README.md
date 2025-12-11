# Wistiq Project

A flash card Application

## Project Architecture

This project uses **Clean Architecture** combined with **Riverpod** for State Management to ensure code flexibility, testability, and maintainability.

### Architecture Layers

```
┌─────────────────────────────────────────────────────────┐
│                  Presentation Layer                      │
│  (View, State Controllers, UI Mappers)                  │
└───────────────────────────┬─────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────┐
│                    Domain Layer                          │
│  (Entities, Use Cases, Validators)                      │
└───────────────────────────┬─────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────┐
│                     Data Layer                           │
│  (Repositories, Services, Data Mappers)                 │
└───────────────────────────┬─────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────┐
│                     Core Layer                           │
│  (Enums, Resources, Utils, Widgets, Logging, Models)   │
└─────────────────────────────────────────────────────────┘
```

### Layer Responsibilities

#### 🎨 **Presentation Layer** (`lib/presentation/`)
- **View**: UI components and screens that display content to users
- **State Controllers**: Manages UI state using Riverpod providers
- **Mappers**: Converts domain entities to UI models

#### 💼 **Domain Layer** (`lib/domain/`)
- **Entities**: Core business objects that represent the heart of the application
- **Use Cases**: Reusable business logic
- **Validators**: Validates data integrity and business rules

#### 💾 **Data Layer** (`lib/data/`)
- **Repositories**: Interface between domain and data sources
- **Services**: Manages data access (Hive, API, etc.)
- **Mappers**: Converts data models to domain entities

#### ⚙️ **Core Layer** (`lib/core/`)
- **Enums**: Constants and enumeration types
- **Resources**: Manages assets (images, colors, strings)
- **Utils**: Shared utility functions
- **Widgets**: Shared UI components
- **Logging**: Error tracking and crash reporting

---

## Project Structure

```
lib/
├── core/                          # Core components and shared utilities
│   ├── Enum/                      # Enumerations and constants
│   ├── errors/                    # Error handling
│   ├── logging/                   # Logging, crash reporting, observers
│   ├── models/                    # Shared data models
│   ├── resources/                 # Assets, colors, strings, icons
│   ├── utils/                     # Utility functions
│   └── widgets/                   # Shared/reusable widgets
│
├── data/                          # Data layer - External data sources
│   ├── mappers/                   # Data ↔ Domain mappers
│   ├── repositories/              # Repository implementations
│   └── service/                   # Services (Hive, APIs, etc.)
│
├── domain/                        # Domain layer - Business logic
│   ├── entities/                  # Core business objects
│   ├── use_cases/                 # Business use cases
│   └── validators/                # Data validation logic
│
├── presentation/                  # Presentation layer - UI
│   ├── mappers/                   # Domain ↔ UI mappers
│   ├── state_controller/          # Riverpod state controllers
│   └── view/                      # UI screens and pages
│
└── main.dart                      # App entry point

```

### Folder Details

| Folder | Description |
| --- | --- |
| **core/** | |
| `Enum/` | Enumerations and constants used throughout the project |
| `errors/` | Custom error classes and error handling utilities |
| `logging/` | Crash reporting, app observers, and logging services |
| `models/` | Shared data models used across layers |
| `resources/` | Asset management: images, colors, strings, icons |
| `utils/` | Reusable utility functions |
| `widgets/` | Shared widgets used across multiple screens |
| **data/** | |
| `mappers/` | Converts data between data models and domain entities |
| `repositories/` | Repository implementations for data access |
| `service/` | Services for managing data sources (Hive, APIs, etc.) |
| **domain/** | |
| `entities/` | Core business objects (pure Dart classes) |
| `use_cases/` | Reusable business logic |
| `validators/` | Validates data according to business rules |
| **presentation/** | |
| `mappers/` | Converts data between domain entities and UI models |
| `state_controller/` | Riverpod providers for UI state management |
| `view/` | UI screens, pages, and widgets |

> [!NOTE]
> This project uses **Clean Architecture** to separate concerns, providing:
> - ✅ Easy to test (testable)
> - ✅ Easy to maintain (maintainable)
> - ✅ Separation of business logic from UI and data sources
> - ✅ Ability to change layer implementations without affecting other parts

---

## Naming Convention

Folder / File 
> lower_snake_case

Class / Enum / Extension 
> PascalCase

Variable / Function / Parameter / Argument 
> lowerCamelCase

# How to run Project 

### widow
- pub command
```
flutter pub get
flutter pub outdated
flutter pub upgrade
flutter pub add 
``` 

- run poject
```
flutter run
```

- generate code
```
dart run build_runner clean
dart run build_runner build --delete-conflicting-outputs
```

# Project Documentation

[Application Design](https://www.figma.com/design/N7obN2ulJKF2pgS9C1GW7u/Wistiq-Project?node-id=0-1&p=f&t=a4qP0LujkF1UIeCc-0)

[Project Management](https://trello.com/b/2linhFU8/wistiq-2025-release-1)

[Share Knowledge](https://www.notion.so/Flutter-Docs-2683cee214d880c79902c0e3e68f24aa?source=copy_link)
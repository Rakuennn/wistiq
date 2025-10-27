# Wistiq Project

A flash card Application

# Project Structure Overview

| Folder | Description |
| --- | --- |
| *core* | Contains core components and shared logic used throughout the project. |
| constant | Stores all constant values and Enum class used in the project  |
| resources | Handles access to various assets and resources (e.g., images, icons, fonts) |
| utils | Contains reusable utility functions that can be used across different parts of the app. |
| widgets | Stores shared widgets or UI components that are reused in multiple screens. |
| *feature* | Contains all the individual screens or pages of the application. all page use MVVM model for app architecture |
| widgets | in each page can have many widgets helper. |
| view | Views describe how to present application data to the user. it's in UI layer |
| view model | View models contain the logic that converts app data into UI State. it's in UI layer |
| *database* | a Database resources for UI layer. it's in Data layer |

> [!NOTE]
> Each page represents a distinct view or section of the app (e.g., Home, Settings, Profile).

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
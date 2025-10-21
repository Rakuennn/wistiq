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
| *feature* | Contains all the individual screens or pages of the application. |
| widgets | in each page use for only in the page. |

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
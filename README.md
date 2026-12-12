# Spoonful

A recipe app built with Flutter for the Mobile App Design (Flutter) final project, semester 2026-2. You can browse meals by category, search by name, read the full recipe and save favorites on the device. Recipe data comes from [TheMealDB](https://www.themealdb.com).

- **Name:** Vijay Kumar Gurung
- **Student ID:** 2024991003
- **Flutter version:** Flutter 3.50.3 • channel stable • https://github.com/flutter/flutter.git

## How to run

1. Install Flutter and start an Android emulator or iOS simulator.
2. Clone this repository:
   ```
   git clone https://github.com/<username>/mobile-app-final-<student ID>.git
   cd mobile-app-final-<student ID>
   ```
3. Get the packages and run the app:
   ```
   flutter pub get
   flutter run
   ```

The app needs an internet connection, because the recipes come from TheMealDB.

## Screenshots

| Home | Search | Meal detail | Favorites |
|------|--------|-------------|-----------|
| ![Home](screenshots/home.png) | ![Search](screenshots/search.png) | ![Detail](screenshots/detail.png) | ![Favorites](screenshots/favorites.png) |

## Features

- Home screen with a grid of all meal categories
- Meal list screen for each category
- Meal detail screen with image, name, category, area, ingredients and instructions
- Search by meal name, with a message when nothing is found
- Favorites saved on the device with shared_preferences (heart on the detail screen)
- Bottom navigation bar: Home, Search, Favorites
- Loading indicators, plus an error message with a Retry button when a request fails
- About screen with my name, student ID and photo

## Optional extensions implemented

- **Random Meal button** (dice icon on the Home app bar)
- **Pull-to-refresh** on the category grid and the meal list screens

## Project structure

```
lib/
  main.dart                 app, theme, bottom navigation bar
  models/
    category.dart           Category + fromJson
    meal.dart               Meal + fromJson / toJson
  services/
    meal_api.dart           every TheMealDB request
    favorites_storage.dart  favorites saved with shared_preferences
  screens/
    home_screen.dart
    meal_list_screen.dart
    meal_detail_screen.dart
    search_screen.dart
    favorites_screen.dart
    about_screen.dart
  widgets/
    meal_card.dart          one row in a meal list
    net_image.dart          network image with loading and error fallback
    error_view.dart         error message + Retry button
```

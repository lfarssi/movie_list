# Movie List

A Flutter application that reads movie data from a JSON file and displays it in an interactive list.

## Features

- **Home Page**: Displays top-rated movies sorted by IMDb rating in descending order
- **Movie Cards**: Each movie shows its poster image, title, and genre
- **Search Bar**: Case-insensitive partial matching search (ilike-style) to find movies by name
- **Movie Detail Page**: Tapping a movie navigates to a detailed view showing:
  - Movie poster
  - Title and IMDb rating
  - Genre and year
  - Runtime, release date, director, actors, awards, language, country, writer, and rating
  - Full plot synopsis
- **Scrollable Content**: Detail page uses `SingleChildScrollView` to prevent overflow
- **Back Navigation**: AppBar on detail page includes movie title and a back button

## Architecture

- **Movie Model** (`lib/models/movie.dart`): Data class with `fromJson` factory constructor for JSON deserialization
- **Home Page** (`lib/main.dart`): Uses `FutureBuilder` to asynchronously load and display movies from JSON
- **Movie Detail Page** (`lib/screens/movie_detail_page.dart`): Detailed movie information view
- **Data Source** (`assets/movies.json`): JSON file containing 20 top-rated movies

## Getting Started

1. Make sure you have Flutter installed
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the app

## Data Loading

Movies are loaded from `assets/movies.json` using `rootBundle.loadString` from `flutter/services.dart` and decoded with `jsonDecode`. The list is sorted by `imdbRating` in descending order before display.

## Search

The search function uses `toLowerCase()` on both the query and movie titles, then checks if the title contains the search string — matching SQL's `ILIKE` behavior. For example, searching "vatar" will return "Avatar".

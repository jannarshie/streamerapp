# Cineverse App Blueprint

## Overview

Cineverse is a movie and TV show streaming application, designed to be a modern and performant alternative to services like Netflix. It will feature a rich user interface, personalized recommendations, and a seamless viewing experience, all powered by Firebase.

## Style & Design Principles

- **Theme:** A sophisticated and modern design with both Light and Dark modes, optimized for a cinematic feel.
- **Color Palette:** A color scheme that is easy on the eyes, with a focus on highlighting content and creating an immersive experience.
- **Typography:** Clean, readable fonts that create a clear visual hierarchy, using the `google_fonts` package.
- **UI Components:** We will use Material 3 components, styled for a polished and premium look.
- **Layout:** A responsive design that works flawlessly on mobile, web, and tablets, with a focus on showcasing movie posters and artwork.

## Features Implemented

### 1. Initial Setup & Theming
- **Project Structure:** Established a clean, scalable project structure.
- **Dependencies:** Added and configured `provider`, `google_fonts`, and `go_router`.
- **Theming:**
    - Implemented a centralized `ThemeData` for both light and dark modes.
    - Set up a `ThemeProvider` using the `provider` package to allow users to toggle the theme.

### 2. Navigation
- **Routing:** Implemented declarative navigation using the `go_router` package.
- **Screens:** Created placeholder screens for `Home`, `Browse`, and `Profile`.
- **Persistent Navigation:**
    - Built a `ScaffoldWithNavBar` widget containing a `BottomNavigationBar`.
    - Used a `ShellRoute` to wrap the main screens, ensuring the navigation bar is persistent.

### 3. HomeScreen
- **Re-branding:** Changed the app name to "Cineverse" and updated the branding.
- **Layout:**
    - Redesigned the `AppBar` with the new app name and a search icon.
    - Implemented a new layout with a `FeaturedMovieCard` and `MovieCarousel` widgets.
- **New Widgets:**
    - `FeaturedMovieCard`: A large card to showcase a featured movie.
    - `MovieCard`: A smaller card for use in carousels.
    - `MovieCarousel`: A reusable widget for displaying a horizontal list of movies.

### 4. BrowseScreen
- **Layout:** Implemented a `GridView` to display movie and TV show categories.
- **New Widget:**
    - `CategoryCard`: A visually appealing card to represent each category.
- **Content:** Used placeholder data for categories and images.

### 5. ProfileScreen
- **Layout:** Designed a clean and user-friendly layout for user settings and information.
- **New Widgets:**
    - `ProfileHeader`: Displays user avatar, name, and email.
    - `SettingsTile`: A reusable `ListTile` for the various settings options.
- **Functionality:**
    - Integrated the `ThemeProvider` to allow users to toggle between dark and light modes.
    - Included placeholders for account settings, notifications, privacy, and a logout button.

## Next Steps: Firebase Integration

With the core UI of the Cineverse app now established, the next major phase is to replace all the placeholder data with real data from a Firebase backend. This will transform the app from a static prototype into a dynamic, data-driven application.

### Firebase Integration Plan:

1.  **Firebase Setup:**
    *   Configure the Firebase project and connect it to the Flutter app.
    *   Set up Firebase Authentication for user login and registration.
    *   Initialize Firestore to store movie, TV show, and user data.
    *   Configure Firebase Storage to host movie posters and other media assets.

2.  **Authentication:**
    *   Replace the placeholder user data in the `ProfileScreen` with data from authenticated Firebase users.
    *   Implement login, registration, and logout functionality.

3.  **Data Modeling:**
    *   Design and implement data models for movies, TV shows, categories, and users in Firestore.

4.  **Dynamic Content:**
    *   Refactor the `HomeScreen`, `BrowseScreen`, and other content-heavy widgets to fetch data from Firestore instead of using static placeholder lists.
    *   Use `FutureBuilder` or `StreamBuilder` widgets to handle asynchronous data loading and display loading indicators.

5.  **Image Loading:**
    *   Load all images (movie posters, category images, user avatars) dynamically from Firebase Storage or by using URLs stored in Firestore.

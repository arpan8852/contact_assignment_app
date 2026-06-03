# Contact Assignment App

## Overview

Contact Assignment App is a Flutter application inspired by Google Contacts. The application allows users to manage their contacts efficiently using a modern Material Design interface and local SQLite database storage.

The app supports complete contact management including creating, viewing, updating, deleting, marking favorites, viewing detailed profiles, and initiating phone calls directly from the application.

---

## Features

### Contact Management

* View all saved contacts
* Add new contacts
* Edit existing contacts
* Delete contacts with confirmation dialog
* View detailed contact profiles

### Favorites

* Mark contacts as favorites
* Remove contacts from favorites
* Dedicated Favorites tab for quick access

### Contact Profile

* View detailed contact information
* Display name, email, and phone number
* Call contact directly from profile screen

### Navigation

* Bottom Navigation Bar

  * Contacts
  * Favorites

### User Experience

* Material Design UI
* Responsive layout across different screen sizes
* Smooth animations and transitions
* Reusable custom widgets
* Form validation for contact information

---

## Technical Implementation

### State Management

The application uses the BLoC (Business Logic Component) pattern for state management.

Implemented BLoCs:

* ContactBloc

  * Add Contact
  * Update Contact
  * Delete Contact
  * Fetch Contacts
  * Toggle Favorites

* ContactHomeBloc

  * Bottom Navigation State Management

### Database

SQLite is used for local data persistence.

Key implementation details:

* Singleton Database Helper pattern
* Local offline storage
* CRUD operations
* Contact persistence across app restarts

Implemented database operations:

* Create Contact
* Read Contacts
* Update Contact
* Delete Contact
* Toggle Favorite Status

### Reusable Components

#### Custom TextFormField Widget

A reusable form field widget was created to:

* Reduce code duplication
* Maintain UI consistency
* Handle validation efficiently

#### Custom AppBar Widget

A reusable custom AppBar was created to:

* Maintain consistent styling
* Improve code reusability
* Simplify screen development

---

## Packages Used

* flutter_bloc
* sqflite
* path_provider
* path
* url_launcher


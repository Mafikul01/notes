# Notes Management App

A professional Flutter application for managing notes with real-time Firebase Cloud Firestore integration. Built with a focus on clean architecture and premium Material 3 design.

## Features

* **Create Notes**: Add new notes with titles and descriptions.
* **Real-time Synchronization**: View notes instantly as they are updated in the cloud.
* **Edit/Update**: Modify existing notes with a seamless UI.
* **Delete**: Remove notes with a confirmation prompt.
* **Dark & Light Mode**: Persistent theme management with a pure black dark mode.
* **Search**: Real-time filtering by title and description.
* **Staggered Animations**: Smooth list entry animations for a premium feel.

## Tech Stack

* **Framework**: Flutter
* **Backend**: Firebase Cloud Firestore
* **State Management**: Provider
* **Storage**: SharedPreferences (for theme persistence)
* **Fonts**: Google Fonts (Plus Jakarta Sans)

## Project Structure

```text
lib/
├── models/      # Data models and Firestore mapping
├── providers/   # State management (Theme)
├── screens/     # UI screens (List, Add/Edit)
├── services/    # Firebase Firestore logic
├── utils/       # Theme colors and constants
└── widgets/     # Reusable UI components
```

## Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/Mafikul01/notes.git
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Ensure you have configured Firebase using the FlutterFire CLI:
   ```bash
   flutterfire configure
   ```
4. Run the application:
   ```bash
   flutter run
   ```

## License

This project is licensed under the MIT License.

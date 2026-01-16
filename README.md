# 🔍 Instagram Account Search App

A Flutter application that allows users to search for Instagram accounts and view their details using an API.  
This project was built to practice **HTTP requests** and handling **API data** in Flutter.

---

## ✨ Features
- 🔎 Search for any Instagram account by username
- 📄 View account details:
  - Profile picture
  - Full name
  - Bio
  - Number of followers / following
  - Number of posts
- ⚡ Responsive and clean UI
- 🌐 Fetch data from API using **HTTP requests**
- 🧩 State management (setState / Bloc optional)

---

## 🛠️ Tech Stack
- **Flutter**
- **Dart**
- **HTTP package** (`http`)
- **JSON parsing**
- Optional: **Bloc/Cubit** for state management

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK
- Android Studio or VS Code
- Emulator or real device

### Installation
```bash
git clone https://github.com/Ahmed2004abdelal/InstagramAccountSearch.git
cd InstagramAccountSearch
flutter pub get
flutter run
lib/
 ├── core/           # Colors, theme, constants
 ├── features/
 │    └── search/
 │         ├── data/     # API & models
 │         ├── logic/    # State management
 │         └── ui/       # Screens
 └── main.dart

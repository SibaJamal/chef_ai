# 🍳 Chef AI

An AI-powered Flutter application that generates personalized recipes based on dietary goals (calories, protein, carbs).

---

## ✨ Overview

Chef AI helps users generate smart meal ideas instantly using AI based on user choices.  
It focuses on simplicity, speed, and personalization, turning basic inputs into full recipe suggestions.

---

## 🚀 Features

- AI-powered recipe generation
- Dietary preference support (calories, protein, carbs)
- Offline-friendly local storage
- Clean and responsive UI
- Cross-platform support (Android, iOS)
- Smooth loading and result states

---

## 🧱 Architecture

This project is built using **Domain-Driven Design (DDD)** with **BLoC** for state management.

### Layers:

- **Presentation Layer** → UI, Widgets, Pages
- **Application Layer** → BLoC, Events, States
- **Domain Layer** → Entities, models
- **Data Layer** → API calls, Repositories, Data Sources

This structure ensures scalability, testability, and maintainability.

---

## 🛠 Tech Stack

- Flutter
- Dart
- BLoC (flutter_bloc)
- REST API integration
- **Google Gemini AI**
- **Hive (local storage)**
- Clean Architecture (DDD principles)

---

## 🤖 AI Integration (Gemini)

This project uses **Google Gemini AI** to generate dynamic recipe suggestions.

Gemini processes user inputs such as:
- available ingredients
- dietary goals
- macronutrient targets

and returns structured, context-aware meal plans.

The integration focuses on:
- fast response generation
- natural language understanding
- personalized output quality

---

## 🗄 Local Storage (Hive)

The app uses **Hive** as a lightweight local database for offline data persistence.

Hive is used to:
- store previously generated recipes
- cache user preferences
- improve performance by reducing repeated API calls

Why Hive:
- fast NoSQL database
- works fully offline
- simple and Flutter-friendly
- no native dependencies

This improves user experience by enabling quick access to past results even without internet connection.

---

## 📸 Screenshots

<p float="left">
  <img src="assets/screenshots/1.png" width="200"/>
  <img src="assets/screenshots/2.png" width="200"/>
  <img src="assets/screenshots/3.png" width="200"/>
  <img src="assets/screenshots/4.png" width="200"/>
    <img src="assets/screenshots/5.png" width="200"/>
  <img src="assets/screenshots/6.png" width="200"/>
  <img src="assets/screenshots/7.png" width="200"/>
</p>

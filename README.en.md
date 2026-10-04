# 🛍️ Mercado Livre App Clone

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B.svg?style=for-the-badge&logo=flutter)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.10-0175C2.svg?style=for-the-badge&logo=dart)](https://dart.dev/)
[![MobX](https://img.shields.io/badge/MobX-2.6.0-FF5722.svg?style=for-the-badge&logo=mobx)](https://mobx.pub/)
[![GetIt](https://img.shields.io/badge/Get_It-9.2.0-5C2D91.svg?style=for-the-badge)](https://pub.dev/packages/get_it)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

> 🇧🇷 [**Português**](README.md) | 🇺🇸 **English Version**

Mobile application built with Flutter featuring reactive state management via MobX and dependency injection with GetIt, recreating the shopping experience, product catalog listing, and real-time cart inspired by Mercado Livre.

## 📌 Quick Navigation

- [📝 About the Project](#-about-the-project)
- [🖼️ Preview](#️-preview)
- [✨ Features](#-features)
- [🛠️ Technologies and Tools Used](#️-technologies-and-tools-used)
- [🏛️ Solution Architecture](#️-solution-architecture)
- [📁 Repository Structure](#-repository-structure)
- [💡 Technical Decisions](#-technical-decisions)
- [🚀 How to Run the Project](#-how-to-run-the-project)

## 📝 About the Project

The **Mercado Livre App Clone** was developed as part of a practical Flutter mobile challenge. The project replicates the e-commerce marketplace interface of Mercado Livre with a strong emphasis on real-time reactivity, modular components, and predictable state management.

Users can browse a product catalog with installment plans, free shipping tags, interactive star ratings, and add items directly to their shopping cart. The global cart state is seamlessly synchronized across all UI components using MobX observables and actions.

## 🖼️ Preview

<div align="center">
  <img src="assets/images/mercado-livre.gif" alt="App Demonstration" width="300"/>
</div>

## 🖼️ Screen (Preview)

<img src="assets/images/mercado-livre.gif" alt="App Demonstration" width="300"/>

## ✨ Features

- **Product Catalog:** Dynamic product listing with item image, title, price, interest-free installment calculations, and free shipping highlight.
- **Async Loading Simulation:** Displays a `CircularProgressIndicator` on startup simulating remote API data retrieval.
- **Reactive Shopping Cart:** Dynamic badge on the `AppBar` displaying real-time item count powered by MobX observables.
- **Duplicate Prevention:** Business logic ensuring a product cannot be added more than once to the shopping cart.
- **Visual Feedback via SnackBar:**
  - 🟡 **Success (Yellow):** Notifies that the product was added to the cart.
  - 🔴 **Warning (Red):** Alerts that the product is already in the cart.
- **Dedicated Cart Page:** Conditional rendering for both empty cart state (`CartEmpty`) and populated cart listing (`CartItems`).
- **Interactive Rating Bar:** 5-star rating system customizable per item using `flutter_rating_bar`.
- **Search & Postal Code Bar:** Integrated search input with postal code (CEP) / location selector layout.

## 🛠️ Technologies and Tools Used

| Layer / Purpose | Technology | Description |
| :--- | :--- | :--- |
| **Mobile Framework** | **Flutter 3.x** | Cross-platform framework for native high-performance mobile apps |
| **Primary Language** | **Dart 3.10+** | Strongly typed, Null-safe, modern object-oriented language |
| **State Management** | **MobX 2.6.0 & Flutter MobX 2.3.0** | Reactive state based on Observables, Actions, and automatic UI reactions |
| **Dependency Injection** | **GetIt 9.2.0** | Service Locator for loose coupling and global store access |
| **Code Generation** | **Build Runner & MobX Codegen** | Automatic boilerplate generation and state bindings (`.g.dart`) |
| **UI Components** | **Flutter Rating Bar 4.0.1** | Interactive widget for star rating and review input |
| **System Icons** | **Cupertino Icons 1.0.8** | Visual elements and iconography conforming to iOS / Material design |
| **Static Analysis & Linter** | **Flutter Lints 6.0.0** | Standardized best practices and lint rules for clean Dart code |

<<<<<<< HEAD
## 🏛️ Solution Architecture

The application adopts a clean separation of concerns using the **Store / Service Locator** pattern, decoupling the presentation layer (UI) from business logic and application state:

```mermaid
graph TD
    subgraph UI ["Presentation Layer (UI / Widgets)"]
        A[HomePage] --> B[SearchBar & CEP Header]
        A --> C[FilterItems]
        A --> D[ListItemsWidget]
        A --> E[CartPage]
        E --> F{Is Cart Empty?}
        F -->|Yes| G[CartEmpty Widget]
        F -->|No| H[CartItems Widget]
    end

    subgraph ServiceLocator ["Dependency Injection"]
        SL[GetIt Locator]
    end

    subgraph StateManagement ["State Management (MobX)"]
        MS[ItemsStore]
        MS --> OBS1[Observable: items]
        MS --> OBS2[Observable: cartItems]
        MS --> ACT1["Action: addItemsInCart()"]
    end

    subgraph Domain ["Domain Models"]
        M1[Item Model]
    end

    SL -.->|Provides Singleton| MS
    D -->|Dispatches Action| ACT1
    OBS1 -->|Updates UI| D
    OBS2 -->|Updates Badge & List| A
    OBS2 -->|Updates UI| H
    MS -->|Manages| M1
```

## 📁 Repository Structure

```text
3- app-mercado-livre/
├── assets/
│   └── images/
│       ├── cart.png               # Empty cart illustration
│       ├── iphone.png             # Product catalog image
│       └── mercado-livre.gif      # Demonstration animated GIF
├── lib/
│   ├── models/
│   │   └── items.model.dart       # Product data model
│   ├── pages/
│   │   ├── cart.page.dart         # Shopping cart page
│   │   └── home.page.dart         # Main screen with search, CEP, and listing
│   ├── store/
│   │   ├── items.store.dart       # MobX Store with reactive state and actions
│   │   └── items.store.g.dart     # Auto-generated code by build_runner
│   ├── widgets/
│   │   ├── cart_empty.widget.dart # Widget for empty cart state
│   │   ├── cart_items.widget.dart # Widget for cart item listing
│   │   ├── filter_items.widget.dart # Filter bar with result count
│   │   └── list_items.widget.dart # Product card, rating, and add-to-cart button
│   └── main.dart                  # Entry point, GetIt registration, and app theme
├── pubspec.yaml                   # Dependency and asset specifications
└── README.md                      # Project documentation
```

## 💡 Technical Decisions

- **Fine-Grained Reactivity with MobX:** Using `Observer` and `ObservableList` to rebuild only the widgets that depend on updated state (such as the cart badge in the AppBar), preventing redundant full-tree repaints.
- **Service Locator with GetIt:** Registering `ItemsStore` as a global singleton at application bootstrap (`main.dart`), avoiding deep prop-drilling or nested `InheritedWidget` providers.
- **Immediate User Feedback:** Centralized `SnackBar` handler using `hideCurrentSnackBar()` before displaying new feedback, preventing notification queues and lag.
- **Store-Level Validation:** Duplicate item checking is handled directly inside the `addItemsInCart()` action in the store layer, ensuring business rules remain encapsulated from the UI.

=======
>>>>>>> 79394d72ede710792230e2b49d745f0074edaa75
## 🚀 How to Run the Project

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed (version 3.10 or higher)
- Compatible [Dart SDK](https://dart.dev/get-dart)
- Android/iOS emulator or connected physical device
- Configured VS Code, Android Studio, or terminal

### Step-by-Step

1. **Clone the repository:**
   ```bash
   git clone https://github.com/ludson96/3-app-mercado-livre.git
   cd 3-app-mercado-livre
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

<<<<<<< HEAD
3. **(Optional) Generate MobX files via Build Runner:**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the application:**
   ```bash
   flutter run
   ```

<div align="center">
  Developed by <strong>Ludson Pereira dos Santos</strong> 🚀<br />
  <a href="https://www.linkedin.com/in/ludson96/">LinkedIn</a> • <a href="https://github.com/ludson96">GitHub</a> • <a href="mailto:ludson_ps27@hotmail.com">E-mail</a>
</div>
=======
3.  **Run the application**:
    ```bash
    flutter run
    ```
>>>>>>> 79394d72ede710792230e2b49d745f0074edaa75

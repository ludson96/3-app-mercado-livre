# Mercado Livre App Clone

🇧🇷 Leia isto em [Português](README.md)

Project developed as part of a challenge, aiming to create a partial clone of the Mercado Livre app's interface and features, using Flutter and MobX for state management.

## 📝 About the Project

The objective of this challenge is to create an application similar to Mercado Livre, where the user can view a list of products and add them to the shopping cart. The application must show the number of products in the cart reactively, meaning that as the user adds a product, the count on the cart icon is updated instantly. This reactivity is implemented using MobX.

## 🖼️ Screen (Preview)

<img src="assets/images/mercado-livre.gif" alt="App Demonstration" width="300"/>

## ✨ Features

-   **Product Listing:** A main page displays a list of 15 products.
-   **Loading Simulation:** On startup, the app displays a `CircularProgressIndicator` for a few seconds, simulating an API call.
-   **Shopping Cart:** A dedicated page to list the items added to the cart.
-   **Reactive Counter:** The cart icon in the `AppBar` shows the number of items, updating in real-time via MobX.
-   **Add to Cart:** Logic to add items to the cart.
-   **Duplicate Check:** The system checks if a product is already in the cart before adding it.
-   **Visual Feedback (SnackBar):**
    - If the product is **not** in the cart, a yellow SnackBar informs that it has been added.
    - If the product is **already** in the cart, a red SnackBar informs that it was not added.
-   **Rating System:** Each product has a 5-star rating that the user can change.

## 🛠️ Technologies Used

-   **Flutter**: Framework for developing cross-platform applications.
-   **Dart**: Programming language used by Flutter.
-   **MobX**: For reactive state management.
-   **GetIt**: Dependency injector to decouple interfaces.

## 🚀 How to Run the Project

To run this project on your local machine, you will need to have Flutter installed. Then, follow the steps below:

1.  **Clone the repository** (if you are using git):
    ```bash
    git clone https://github.com/ludson96/3-app-mercado-livre.git

    cd 3-app-mercado-livre
    ```

2.  **Install the dependencies** with Flutter:
    ```bash
    flutter pub get
    ```

3.  **Run the application**:
    ```bash
    flutter run
    ```

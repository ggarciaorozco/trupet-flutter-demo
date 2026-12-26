# TruPet Kitchen — Flutter E-Commerce Demo

A responsive cross-platform e-commerce prototype built with **Flutter & Dart** for a natural freeze-dried pet treats brand. Focused on modern editorial UI patterns, smooth client-side state management, and practical shopping flows.

> **Note:** This is an independent portfolio concept and demo project. Checkout and authentication flows are simulated locally with no real charges or external payment processing.

## Key Features
- **Modern UI Architecture:** Asymmetric Bento Grid showcase, organic Gradient Mesh background, subtle Glassmorphism (`BackdropFilter`), soft Neumorphism accents, and scroll-linked Parallax hero imagery.
- **Responsive Layout:** Adapts seamlessly across desktop web (Chrome) and mobile viewports.
- **Interactive Catalog:** Filter products by pet category (All, Dogs, Cats), inspect detailed product pages, and toggle subscription pricing (**15% off**) with selectable delivery frequencies (30, 45, 60, 90 days).
- **Custom Pack Builder:** Interactive `Pack x5` builder allowing users to mix and match their preferred proteins.
- **Cart & Order Persistence:** Local storage via `shared_preferences` for cart items, past orders, and one-tap reordering.
- **Demo Account Flow:** Local login/registration UI with form validation.

## Tech Stack
- **Framework:** Flutter (Web & Mobile)
- **Language:** Dart
- **Local Persistence:** `shared_preferences`
- **Typography & Assets:** Custom `Assistant` font family and local product photography.

## Project Structure
```text
lib/
├── data/         # Mock product catalog
├── models/       # Product, CartItem, and PastOrder models
├── screens/      # Auth, Pack Builder, and Product Detail views
├── services/     # Local storage service (SharedPreferences)
├── widgets/      # Reusable UI components (Bento Grid, Glass, Mesh, Neu)
└── main.dart     # App entry point and main storefront

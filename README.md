# Hexashop — Flutter E-Commerce Web App

A responsive e-commerce application built with **Flutter** and **Supabase**, using **clean architecture**, **BLoC** for state management, and **Firebase Hosting** for deployment.

## Features

- Email/password **sign up**, **login**, and **logout**
- **Homescreen** with hero section, explore grid, and product listings
- **Favorites** toggle on products (`product_isFav`)
- **Shopping cart** — add, update quantity, remove items
- **Checkout** — places order in Supabase and clears cart
- **Responsive UI** for web/tablet and mobile layouts

---

## Tech Stack

| Layer | Tools |
|---|---|
| UI | Flutter, Material 3 |
| State | `flutter_bloc` |
| Backend | Supabase (Auth, Postgres, RPC) |
| DI | `get_it` |
| Errors | `fpdart` (`Either<Failure, T>`) |
| Hosting | Firebase Hosting |

---

## Architecture

The app follows **feature-first clean architecture**:

```
Presentation  →  Domain  →  Data  →  Supabase
   (BLoC/UI)      (Use cases)  (Repository)  (API/RPC)
```

### Data flow example (add to cart)

```
UI event
  → CartBloc
    → InsertCart (use case)
      → CartRepository
        → CartRemoteDataSource
          → Supabase `cart` table
```

### Project structure

```
lib/
├── core/                 # Shared widgets, theme, utils, secrets
├── init_dependency.dart  # GetIt + Supabase init
├── main.dart
└── features/
    ├── auth/             # Login, signup, session, logout
    ├── homescreen/       # Products, categories, favorites
    ├── cart/             # Cart CRUD + checkout UI
    └── order/            # place_order RPC
```

Each feature typically contains:

| Folder | Responsibility |
|---|---|
| `presentation/` | Widgets, BLoC, screens |
| `domain/` | Entities, repository contracts, use cases |
| `data/` | Models, datasources, repository implementations |

### BLoCs

| BLoC | Purpose |
|---|---|
| `AuthBloc` | Login, signup, logout, session restore |
| `ProductsBloc` | Fetch categories/products, toggle favorites |
| `CartBloc` | Cart operations + checkout (`PlaceOrder`) |

---

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.9+)
- A [Supabase](https://supabase.com) project
- [Firebase CLI](https://firebase.google.com/docs/cli) (optional, for hosting)
- [Git](https://git-scm.com/)

---

## Setup

### 1. Clone and install dependencies

```bash
git clone https://github.com/Kishor-S-2004/e-commerce.git
cd e-commerce
flutter pub get
```

### 2. Configure Supabase credentials

Edit `lib/core/secrets/secrets.dart` with your project values from **Supabase → Project Settings → API**:

```dart
class Secrets {
  static const supabaseUrl = 'YOUR_SUPABASE_URL';
  static const anonKey = 'YOUR_SUPABASE_ANON_KEY';
}
```

> Do not commit real keys to a public repository. Use environment-specific config for production.

### 3. Supabase database

Create these tables in your Supabase project (SQL Editor or Table Editor):

**`product_categories`**
- `product_category_id`, `product_category`, `product_category_description`

**`products`**
- `id`, `product_name`, `product_image_url`, `product_category_id`, `product_isFav`, `price`

**`cart`**
- `id`, `user_id`, `product_id`, `quantity`

Run the SQL scripts in the `supabase/` folder (in order):

1. `supabase/products_rls.sql` — RLS for products and favorites
2. `supabase/orders.sql` — `orders`, `order_items`, and `place_order` RPC

Enable **Email** auth under **Supabase → Authentication → Providers**.

For web hosting, add your Firebase URLs under **Authentication → URL Configuration**:
- `https://your-project.web.app`
- `https://your-project.firebaseapp.com`

### 4. Run locally

```bash
# Web
flutter run -d chrome

# Or list devices
flutter devices
```

---

## Deploy to Firebase Hosting

```bash
flutter build web --release
firebase login
firebase deploy --only hosting
```

Firebase serves files from `build/web` (see `firebase.json`).

After deploy, hard-refresh the browser (`Ctrl+Shift+R`) to avoid cached assets.

---

## Key user flows

| Action | What happens |
|---|---|
| Login | Supabase Auth → `AuthBloc` → Homescreen |
| Add to cart | `InsertCart` → Supabase `cart` → snackbar + stay on home |
| Cart icon (header) | `GetCartEvent` → navigate to cart screen |
| Checkout | `PlaceOrder` → `place_order` RPC → order saved, cart cleared → home |
| Logout | `signOut()` → login screen, cart reset |

---

## Assets

Images live in `assets/` and are declared in `pubspec.yaml` (`women1.jpg`, `men1.jpg`, `explore*.jpg`, etc.).

After adding new assets:

```bash
flutter pub get
flutter run   # full restart required, not hot reload
```

---

## Troubleshooting

| Issue | Fix |
|---|---|
| No products shown | Check RLS policies and `product_category_id` links |
| Favorites not saving | Run `supabase/products_rls.sql` |
| Checkout fails | Run `supabase/orders.sql`; ensure user is logged in |
| Hosted site shows old UI | `flutter build web --release` then redeploy; hard-refresh browser |
| `git push` 401 | Use a GitHub PAT or SSH — passwords are not supported for HTTPS push |

---

## License

This project is for educational / portfolio use.

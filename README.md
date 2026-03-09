# Whirl – Flutter Web App

> **"Your everyday tasks, automated."** — pixel-perfect Flutter web landing page
> built with Clean Architecture and smooth animated transitions.

---

## 📁 Project Structure

```
whirl_app/
├── lib/
│   ├── main.dart                  # App entry point — MaterialApp.router + GoRouter
│   ├── core/
│   │   ├── theme/
│   │   │   └── app_theme.dart     # AppColors, AppTheme (Material 3, Google Fonts)
│   │   ├── routes/
│   │   │   └── app_router.dart    # GoRouter — FadeTransition / SlideTransition
│   │   └── widgets/
│   │       ├── nav_bar.dart       # Sticky top navigation with hover effects
│   │       └── animated_card.dart # AnimatedHoverCard (elevation pop) & FlipCard
│   └── features/
│       ├── home/presentation/
│       │   ├── pages/home_page.dart
│       │   └── widgets/
│       │       ├── hero_section.dart
│       │       ├── trusted_section.dart
│       │       ├── features_section.dart
│       │       ├── care_section.dart
│       │       ├── about_section.dart
│       │       ├── cta_section.dart
│       │       ├── tasks_section.dart
│       │       ├── blog_section.dart
│       │       ├── get_started_section.dart
│       │       └── footer_section.dart
│       ├── pricing/presentation/pages/pricing_page.dart
│       ├── integrations/presentation/pages/integrations_page.dart
│       └── learn/presentation/pages/learn_page.dart
├── assets/
│   ├── icons/    ← TODO: Place SVG/PNG icons here
│   └── images/   ← TODO: Place illustration PNGs here
├── web/
│   └── index.html
├── pubspec.yaml
├── Dockerfile
├── nginx.conf
└── .dockerignore
```

---

## 🚀 Quick Start (Local Development)

### Prerequisites
- Flutter SDK ≥ 3.0.0 (with web support enabled)
- Chrome browser

### Steps

```bash
# 1. Navigate into the project
cd whirl_app

# 2. Fetch dependencies
flutter pub get

# 3. Run in Chrome (desktop web)
flutter run -d chrome

# Optional: run with a specific port
flutter run -d chrome --web-port=3000
```

---

## 🐳 Docker (Production Build)

### Build the image
```bash
docker build -t whirl-web .
```

### Run the container
```bash
docker run -p 8080:80 whirl-web
```

Open **http://localhost:8080** in your browser.

### One-liner
```bash
docker build -t whirl-web . && docker run -p 8080:80 whirl-web
```

---

## 🖼️ Adding Assets (TODO)

The codebase has `// TODO` comments wherever icons or illustrations should be inserted.

1. Place your assets in:
   - `assets/icons/` — SVG/PNG icons (logo, feature icons, social icons)
   - `assets/images/` — Illustration PNGs (hero, care, cta, blog thumbnails)

2. They are already declared in `pubspec.yaml` under `flutter.assets`.

3. Replace the placeholder `Icon(...)` widgets with:
   ```dart
   Image.asset('assets/images/hero_illustration.png')
   // or for SVG:
   SvgPicture.asset('assets/icons/logo.svg')
   ```

---

## 🎨 Key Design Tokens (`lib/core/theme/app_theme.dart`)

| Token | Value |
|---|---|
| `AppColors.primary` | `#1B6CA8` |
| `AppColors.accentYellow` | `#FFC949` |
| `AppColors.accentPink` | `#FFB5B5` |
| `AppColors.textDark` | `#1A1A2E` |
| `AppColors.textGray` | `#6B7280` |
| Font family | Inter (Google Fonts) |

---

## ✨ Implemented Features

- ✅ **Pixel-perfect layout** matching the Figma/screenshot design
- ✅ **Sticky navigation** with hover states and active route highlighting
- ✅ **Page transitions** — FadeTransition (Home/Pricing) and SlideTransition (Integrations/Learn)
- ✅ **Navigator** — Handled via GoRouter with `CustomTransitionPage`
- ✅ **Card hover animations** — `AnimatedHoverCard` scales up + shadow elevation pop
- ✅ **FlipCard widget** — ready for use in product/feature showcases
- ✅ **Expandable accordion** — CareSection feature list
- ✅ **Responsive layout** — `LayoutBuilder` + `MediaQuery` with 1200px max-width
- ✅ **Mouse scroll on desktop** — custom `ScrollBehavior`
- ✅ **Docker** — multi-stage Flutter build → Nginx serve
- ✅ **Clean Architecture** — `core/` + `features/` layer separation

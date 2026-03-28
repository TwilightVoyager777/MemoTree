# MemoTree

[English](./README.md) | [中文](./README_CN.md)

![Swift](https://img.shields.io/badge/Swift-5.9-FA7343?logo=swift&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-16.0+-000000?logo=apple&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-4.0-0D96F6?logo=swift&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-15+-1575F9?logo=xcode&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

> A city-walking exploration app for iOS — combining social discovery, AR navigation, and gamified achievements for the curious urban wanderer.

---

## Architecture

```
┌─────────────────────────────────────────┐
│             iOS Client (SwiftUI)        │
│                                         │
│  ┌──────────┐  ┌──────────┐  ┌───────┐ │
│  │ Discover │  │   Map    │  │  AR   │ │
│  │  Routes  │  │  MapKit  │  │ ARKit │ │
│  └──────────┘  └──────────┘  └───────┘ │
│  ┌──────────┐  ┌──────────┐  ┌───────┐ │
│  │  Create  │  │ Discuss  │  │Badge  │ │
│  │  Routes  │  │Community │  │System │ │
│  └──────────┘  └──────────┘  └───────┘ │
│                                         │
│     Services Layer (Combine / async)    │
│  AuthService · RouteService · Network   │
│  LocationManager · ARNavigationManager  │
└────────────────────┬────────────────────┘
                     │ HTTP/REST
                     │ localhost:8080/api
                     ▼
┌─────────────────────────────────────────┐
│         Backend (Spring Boot)           │
│                                         │
│  /api/auth/*   /api/routes/*            │
│  /api/user/*                            │
│                                         │
│           MySQL / PostgreSQL            │
└─────────────────────────────────────────┘
```

---

## Directory Structure

```
MemoTree/
├── MemoTree.xcodeproj/         # Xcode project
├── MemoTree/                   # App source
│   ├── MemoTreeApp.swift       # Entry point
│   ├── Models/                 # Data models
│   │   ├── User.swift          # User & auth models
│   │   ├── Route.swift         # Route & waypoint models
│   │   ├── Badge.swift         # Achievement badge models
│   │   └── AttractionInfo.swift
│   ├── Services/               # Business logic & networking
│   │   ├── NetworkService.swift      # URLSession + Combine HTTP client
│   │   ├── AuthService.swift         # JWT auth & session management
│   │   ├── RouteService.swift        # Route CRUD & search
│   │   ├── LocationManager.swift     # CoreLocation
│   │   ├── ARNavigationManager.swift # ARKit navigation
│   │   ├── BadgeManager.swift        # Achievement tracking
│   │   └── ImageRecognitionService.swift # CoreML
│   ├── Views/                  # SwiftUI views
│   │   ├── Auth/               # Login · Register · Onboarding · Tutorial
│   │   ├── Discover/           # Featured routes · Swipe cards
│   │   ├── Map/                # MapKit map · CoreML
│   │   ├── Create/             # Route editor & preview
│   │   ├── Discuss/            # Community feed
│   │   ├── Profile/            # User profile & settings
│   │   ├── Badge/              # Badge collection & detail
│   │   ├── Route/              # Route detail · AR navigation
│   │   ├── AR/                 # AR scanner · Camera
│   │   └── MainTabView.swift   # Tab bar controller
│   ├── Extensions/             # Swift extensions
│   └── Assets.xcassets/        # Images & colors
├── MemoTreeTests/              # Unit tests
├── MemoTreeUITests/            # UI tests
├── README.md                   # This file
└── BUGFIX.md                   # Compile-fix notes (frontend ↔ backend type alignment)
```

---

## Features

| Tab | Feature | Key Technology |
|-----|---------|---------------|
| Discover | Browse featured & popular routes, swipe cards | SwiftUI, RouteService |
| Map | Interactive map with route overlays | MapKit, CoreLocation |
| Create | Route editor with waypoints & preview | SwiftUI forms |
| Discuss | Community posts & comments | NetworkService |
| Profile | User stats, badges, settings | AuthService |
| AR | Scan attractions, turn-by-turn AR navigation | ARKit, CoreML, RealityKit |
| Badges | Gamified achievement system | BadgeManager |

---

## Quick Start

### Requirements
- Xcode 15+
- iOS 16+ device or simulator
- Backend running at `http://localhost:8080` (Spring Boot)

### Run the Backend
```bash
# From your Spring Boot project directory
./mvnw spring-boot:run
# Starts on port 8080; auto-seeds test users (admin / walker / explorer)
```

### Run the iOS App
```bash
# Open the Xcode project
open MemoTree.xcodeproj
```
Select a simulator or connected device, then press **⌘R**.

The app connects to `http://localhost:8080/api` by default (configured in `NetworkService.swift`).

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| UI Framework | SwiftUI 4 |
| Reactive | Combine |
| Maps | MapKit + CoreLocation |
| AR | ARKit + RealityKit |
| ML | CoreML |
| Networking | URLSession (REST/JSON) |
| Auth | JWT (Bearer token via UserDefaults) |
| Backend (separate) | Spring Boot + MySQL |

---

## License

[MIT](./LICENSE) © 2025 MemoTree

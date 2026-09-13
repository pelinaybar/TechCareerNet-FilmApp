# Film Store — SwiftUI Movie App

A feature-rich SwiftUI movie-store project developed around browsing, searching, saving, purchasing, and playing movie content.

![Swift](https://img.shields.io/badge/Swift-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-0D96F6?logo=swift&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-MVVM-6C63FF)

## Features

- Remote movie catalogue
- Category filters and search
- Movie detail and review sections
- Saved and recently viewed movies
- Cart management and quantity selection
- Payment-sheet interface
- Purchased-movie collection
- Custom movie player interface
- Loading, empty, and error states

## Architecture

The project separates data and presentation responsibilities:

```text
FilmStoreApp2/
├── Data/
│   ├── Models/
│   ├── Network/
│   └── Repositories/
└── Presentation/
    ├── Components/
    ├── ViewModels/
    └── Views/
```

The UI follows an MVVM-oriented structure with async network calls, repositories for local state, and reusable SwiftUI components.

## Run

1. Clone the repository.
2. Open `FilmStoreApp2.xcodeproj` in Xcode.
3. Select an iOS simulator.
4. Build and run with `⌘R`.

> The project uses a third-party educational movie API. Availability and transport-security requirements may vary.

See [README_ARCHITECTURE.md](FilmStoreApp2/README_ARCHITECTURE.md) for additional implementation notes.

---

[Portfolio](https://pelinaybar.com) · [GitHub Profile](https://github.com/pelinaybar)

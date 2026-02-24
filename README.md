# iOS Rick and Morty API

Une application iOS SwiftUI `iOSRickMortyApi` interagissant avec l'API publique de Rick & Morty. L'application permet de rechercher et d'afficher des personnages, des épisodes et des lieux, tout en respectant les principes de la **Clean Architecture** et du **Clean Code**.

## 📸 Captures d'écran

|                Personnages                |                Épisodes                 |           Gestion d'erreur            |
| :---------------------------------------: | :-------------------------------------: | :-----------------------------------: |
| <img src="charactertab.png" width="250"/> | <img src="episodeTab.png" width="250"/> | <img src="errorTab.png" width="250"/> |

## 🏗️ Architecture Technique (MVVM + Clean Architecture)

Le projet utilise le motif **MVVM (Model-View-ViewModel)** enrichi de concepts de Clean Architecture tels que l'**Inversion de Dépendance (Dependency Inversion)**.

```mermaid
graph TD
    subgraph UI Layer - Views
        ContentView[ContentView]
        SearchView[SearchView]
        TabButtonView[TabButtonsView]
        CharacterItem[CharacterItem]
    end

    subgraph Presentation Layer - ViewModels
        ViewModel[RickAndMortyAPIViewModel]
    end

    subgraph Domain & Data Layer - Services
        CharacterService[CharacterService]
        LocationService[LocationService]
        EpisodeService[EpisodeService]

        CharProto(CharacterServiceProtocol)
        LocProto(LocationServiceProtocol)
        EpiProto(EpisodeServiceProtocol)
    end

    subgraph Networking Layer
        APIClient[APIClient]
        APIProto(APIClientProtocol)
    end

    ContentView -->|Observe| ViewModel
    SearchView -->|Update Search| ViewModel
    TabButtonView -->|Update Tab| ViewModel

    ViewModel -.->|Injects & Utilise| CharProto
    ViewModel -.->|Injects & Utilise| LocProto
    ViewModel -.->|Injects & Utilise| EpiProto

    CharacterService -.->|Conforme à| CharProto
    LocationService -.->|Conforme à| LocProto
    EpisodeService -.->|Conforme à| EpiProto

    CharacterService -.->|Injects & Utilise| APIProto
    LocationService -.->|Injects & Utilise| APIProto
    EpisodeService -.->|Injects & Utilise| APIProto

    APIClient -.->|Conforme à| APIProto
    APIClient -->|HTTP Requests| RickAndMortyAPI((Rick & Morty API))
```

### Améliorations Clean Code & Clean Architecture apportées :

1. **Inversion de Dépendances (Dependency Inversion) :** Création de protocoles pour la couche réseau (`APIClientProtocol`) et pour les services (`CharacterServiceProtocol`, `LocationServiceProtocol`, `EpisodeServiceProtocol`). Les classes concrètes dépendent désormais de ces abstractions.
2. **Injection de Dépendances :** Le `RickAndMortyAPIViewModel` reçoit ses services via l'initialiseur au lieu de les instancier fortement, facilitant ainsi les futurs tests unitaires avec des mocks.
3. **Optimisation du flux d'états (State Management) :** Simplification du basculement des états `.loading`, `.success` et `.error` dans la méthode de recherche de l'application pour réduire le code dupliqué.
4. **Clean Code UI :** Résolution des conflits de nommage dans `ContentView` (ex: renommage de la méthode `EmptyView()` locale en `CustomEmptyStateView()`).

## 🛠️ Stack Technique

- **Langage:** Swift 5+
- **Interface Utilisateur:** SwiftUI
- **Architecture:** MVVM avec principes SOLID
- **Réseau:** URLSession (async/await)
- **Gestion d'état:** `@StateObject`, `@Published`, Combine

## 🚀 Installation

1. Cloner le dépôt.
2. Ouvrir `iOSRickMortyApi.xcodeproj` dans **Xcode 15+**.
3. Compiler et lancer l'application sur le simulateur iOS ou sur un appareil physique (⇧ + ⌘ + R).

---

_Ce projet a été refactorisé et optimisé pour être maintenable, testable et modulaire._

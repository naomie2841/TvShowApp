# TvShow iOS App 📺

An iOS native application built with **SwiftUI** to discover and explore movies and TV shows using **The Movie Database (TMDB)** API.

## ✨ Features

### 🏠 Home Page
- **Popular content display**: Trending movies and TV shows
- **Interactive grid**: Smooth navigation with `LazyVGrid`
- **Media cards**: Preview with poster, title, rating and favorite button

### 🔍 Advanced Search
- **Real-time search**: Instant results as you type
- **Type filters**: Movies, TV shows, or show all
- **Modal interface**: Optimized user experience

### 📱 Detail View
- **Immersive design**: Backdrop background with gradient overlay
- **Complete information**: Title, year, type, synopsis, rating
- **Integrated video player**: YouTube trailers
- **User actions**: Share and favorites management

### ⭐ Favorites Management
- **Local persistence**: Saved with **UserDefaults** (deliberate choice for this exercise, although CoreData would generally be preferable for more complex data)
- **Singleton pattern**: `FavoritesManager` for data consistency
- **Dedicated interface**: Favorites list with deletion

### 📤 Sharing
- **Simple functionality**: Basic sharing implementation suitable for this exercise scope
- **Native iOS sharing**: Uses system share sheet for maximum compatibility

## 🛠 Technical Architecture

### 🏗 MVVM Pattern
```
📁 Models/
├── Media.swift           # Main data model
├── Video.swift          # Video/trailer model
└── MediaType.swift      # Media type enumeration

📁 ViewModels/
├── HomeVM.swift         # Home page logic
├── SearchVM.swift       # Search logic
└── DetailsVM.swift      # Detail view logic

📁 Views/
├── HomePageView.swift   # Main interface
├── SearchModalView.swift # Search interface
├── DetailsView.swift    # Detail interface
└── Components/          # Reusable components
    ├── MediaCard.swift
    ├── RemoteImageView.swift
    └── VideoPlayerView.swift
```

### 🌐 Network Layer
- **Centralized service**: `TMDBService` with Singleton pattern
- **REST API**: Full TMDB API integration
- **Error handling**: Robust error management with user-friendly messages
- **Protocol-oriented**: Uses protocols for better testability and extensibility

### 🔄 State Management
- **Combine framework**: Reactive programming for data flow
- **ObservableObject**: SwiftUI state management
- **Published properties**: Automatic UI updates

### 🧪 Testing Strategy
- **Unit tests**: XCTest framework with mock services
- **UI tests**: Complete user flow testing with mock data
- **Protocol abstraction**: Easy mocking and testing through protocols

## 💡 Design Decisions

### Why UserDefaults over CoreData?
For this exercise, **UserDefaults** was chosen for favorites storage due to:
- **Simplicity**: Straightforward implementation for basic data
- **Exercise scope**: Appropriate for the current requirements
- **Note**: For production apps with complex data relationships, **CoreData would be the better choice**

### Protocol-Oriented Approach
- **TMDBServiceProtocol**: Enables easy mocking for tests
- **Extensibility**: Simple to add new service implementations
- **Testability**: Clean separation between real and mock services

### Simple Sharing Implementation
- **Native iOS sharing**: Leverages system capabilities
- **Exercise-appropriate**: Focused implementation suitable for learning purposes
- **Extensible**: Easy to enhance with custom sharing options

## 📋 Requirements
- iOS 16.0+
- Xcode 15+
- Swift 5.9+

## 🚀 Setup
1. Clone this repository
2. Open `TvShow.xcodeproj`
3. Build & run the `TvShow` target on simulator or device

## 🧪 Testing
Unit and UI tests are written using **XCTest** with comprehensive mock data.

### Run Tests
- **Via Xcode**: `Cmd + U`
- **From terminal**:
  ```bash
  xcodebuild test -scheme TvShow -destination 'platform=iOS Simulator,name=iPhone 15'
  ```

### Test Coverage
- **Unit Tests**: ViewModels, Services, and Data Models
- **UI Tests**: Complete user journeys with mock data
- **Mock Implementation**: Full mock service for reliable testing

## 📖 Key Learning Points
- **SwiftUI best practices**: Modern iOS UI development
- **MVVM architecture**: Clean separation of concerns
- **Combine framework**: Reactive programming patterns
- **Protocol-oriented programming**: Better testability and extensibility
- **iOS testing**: Both unit and UI testing strategies

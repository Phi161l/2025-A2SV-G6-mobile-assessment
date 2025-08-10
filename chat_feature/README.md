# Auth Feature

## Overview
This Flutter project implements an **Authentication Feature** using clean architecture principles.  
It includes user signup, login, logout, and authentication status checking with a well-structured layered design.

## Architecture
The project follows **Clean Architecture** with three main layers:

- **Data Layer** – Responsible for data retrieval and storage.
- **Domain Layer** – Contains business logic, entities, repository interfaces, and use cases.
- **Presentation Layer** – UI and state management using the Bloc pattern, including pages and widgets.

## Folder Structure
```
lib/
└── features/
    └── auth/
        ├── data/
        ├── domain/
        └── presentation/
core/
test/
```

## Dependencies
- Flutter SDK (>=3.8.1)  
- http  
- flutter_secure_storage  
- bloc & flutter_bloc  
- dartz  
- get_it  
- internet_connection_checker  
- mocktail *(dev dependency)*  
- flutter_test *(dev dependency)*  

## Testing
- Unit tests cover data sources and bloc logic.  
- Uses **mocktail** for mocking dependencies.  

Run tests:
```bash
flutter test
```

## Screenshots
### Splash Screen
![Splash Screen](images/splash.png)

### Home Screen
![Home Screen](images/home.png)

### Sign In Screen
![Sign In Screen](images/signin.png)

### Sign Up Screen
![Sign Up Screen](images/signup.png)

## How to Clone and Run
1. Clone the repository:  
   ```bash
   git clone https://github.com/yourusername/your-repo.git
   ```
2. Navigate to the project directory:  
   ```bash
   cd your-repo
   ```
3. Get dependencies:  
   ```bash
   flutter pub get
   ```
4. Run tests:  
   ```bash
   flutter test
   ```
5. Run the app on an emulator or device:  
   ```bash
   flutter run
   ```

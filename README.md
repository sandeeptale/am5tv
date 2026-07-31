# Urban Services - Flutter Production App

## Project Overview
This project is a complete, production-ready Flutter application resembling Urban Company. It adopts modern Flutter best practices and demonstrates architecture designed for scalability, maintainability, and clean UI/UX with responsiveness.

## Architecture
We use the **Feature-First Clean Architecture**. The codebase is structured using domain-driven design, incorporating Separation of Concerns with the following layers:
- **Presentation Layer**: UI Components, State Control (`flutter_bloc`/`cubit`).
- **Domain Layer**: Business logic, UseCases, and Entities.
- **Data Layer**: Repositories implementations, DataSources, and Models.

## Folder Structure
```
lib/
  core/
    config/
    constants/
    theme/
    network/
    error/
    utils/
    widgets/
    storage/
    router/
    di/
  features/
    home/
    services/
    cart/
    booking/
    common/
```

## Packages Used
- `flutter_bloc` & `equatable` for State Management
- `get_it` & `injectable` for Dependency Injection
- `go_router` for declarative routing
- `dio` & `pretty_dio_logger` for networking
- `hive` & `hive_flutter` for local persistence
- `flutter_screenutil` for responsiveness

## Flutter Version
- Developed & Tested with the Latest Stable Flutter (>= 3.0.0).

## How to Run
1. Ensure Flutter is installed.
2. Clone repository and run `flutter pub get`.
3. Due to code generation requirements, execute:
   `flutter pub run build_runner build --delete-conflicting-outputs`
4. Run the app: `flutter run`

## APK Generation
To generate the production-ready APK:
`flutter build apk --release`

## Assumptions
- The Mock API `/products` from DummyJSON serves as the Service/Catalogue endpoints.
- Network connection validation happens seamlessly using Interceptors & Usecase pre-checks.
- Storage falls back strictly onto `Hive`.
- The POST `/booking` handles mock simulations gracefully when disconnected/rejected.


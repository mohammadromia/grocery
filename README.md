Flutter Grocery Shop App

A Flutter application that displays a list of grocery shops with search, filter, and sort functionality. Built using Cubit/BLoC for state management.

connect server using dio

Features

Display Shops: Each shop card shows:

Cover Photo

Shop Name

Description

Estimated Delivery Time (ETA)

Minimum Order Amount

Location

Availability Badge (Open/Closed)

Search: Debounced search by shop name or description.

Sort:

ETA (Ascending)

Minimum Order Amount (Ascending)

Filter:

Toggle between "Open Only" and "All"

State Management:

BLoC/Cubit architecture

Clear button to reset filters

No Results state

Error Handling: Graceful handling of network errors with loading, error, and empty states.

Architecture

State Management: Cubit (Flutter Bloc)

Dependency Injection: Injectable + get_it

Networking: API integration for fetching shops

Secure Config: API keys are stored in .env

architecture (clean architecture)

lib/
 ├─ core/           # Shared utilities, styles, and widgets
 ├─ features/
 │   └─ shop/
 │       ├─ data/   # API, repositories
 │       ├─ domain/ # Models
 │       └─ presentation/
 │           ├─ cubit/   # ShopCubit & ShopState
 │           ├─ widgets/ # ShopCard, FilterSheet
 │           └─ pages/   # ShopPage
 └─ main.dart
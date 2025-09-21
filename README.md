# E-Commerce iOS App

A modern e-commerce iOS application built with SwiftUI using MVVM architecture pattern.

## Features

### 🛍️ Product Management
- Browse products by categories
- Search functionality
- Product details with images
- Rating and review system
- Price display with discount support

### 🛒 Shopping Cart
- Add/remove products
- Quantity management
- Real-time cart updates
- Order summary with tax and shipping

### 💳 Checkout Process
- Shipping address form
- Multiple payment methods
- Order confirmation
- Order tracking

### 👤 User Profile
- User information management
- Order history
- Profile editing
- Statistics dashboard

### 🎨 Modern UI/UX
- Clean and intuitive design
- Dark mode support
- Responsive layout
- Smooth animations

## Architecture

The app follows the **MVVM (Model-View-ViewModel)** architecture pattern:

### Models
- `Product.swift` - Product data model
- `User.swift` - User data model
- `CartItem.swift` - Shopping cart item model
- `Order.swift` - Order and address models

### ViewModels
- `ProductViewModel.swift` - Manages product data and filtering
- `CartViewModel.swift` - Handles shopping cart operations
- `UserViewModel.swift` - Manages user data and authentication

### Views
- `MainTabView.swift` - Main tab navigation
- `HomeView.swift` - Home screen with featured products
- `ProductListView.swift` - Product catalog with filters
- `ProductDetailView.swift` - Individual product details
- `CartView.swift` - Shopping cart interface
- `CheckoutView.swift` - Checkout process
- `ProfileView.swift` - User profile and settings

### Services
- `ProductService.swift` - Product data management
- `UserService.swift` - User data management
- `SampleData.swift` - Sample data for development

## Requirements

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## Getting Started

1. Open `ECommerceApp.xcodeproj` in Xcode
2. Select your target device or simulator
3. Build and run the project (⌘+R)

## Project Structure

```
ECommerceApp/
├── Models/
│   ├── Product.swift
│   ├── User.swift
│   ├── CartItem.swift
│   └── Order.swift
├── ViewModels/
│   ├── ProductViewModel.swift
│   ├── CartViewModel.swift
│   └── UserViewModel.swift
├── Views/
│   ├── MainTabView.swift
│   ├── HomeView.swift
│   ├── ProductListView.swift
│   ├── ProductCard.swift
│   ├── ProductDetailView.swift
│   ├── CartView.swift
│   ├── CheckoutView.swift
│   └── ProfileView.swift
├── Services/
│   ├── ProductService.swift
│   ├── UserService.swift
│   └── SampleData.swift
├── Assets.xcassets/
└── Preview Content/
```

## Key Features Implementation

### State Management
- Uses `@StateObject` and `@ObservableObject` for reactive UI updates
- Environment objects for sharing data between views
- Published properties for automatic UI updates

### Navigation
- Tab-based navigation for main sections
- Sheet presentations for modals
- Navigation stack for detail views

### Data Flow
- Services handle data fetching and business logic
- ViewModels manage state and coordinate between views and services
- Models define data structures

### UI Components
- Reusable components like `ProductCard` and `CartItemRow`
- Custom search bar and category chips
- Responsive grid layouts
- Loading states and error handling

## Sample Data

The app includes comprehensive sample data including:
- 8 sample products across different categories
- User profile information
- Sample orders with different statuses
- Realistic pricing and discount information

## Future Enhancements

- Real API integration
- User authentication
- Push notifications
- Wishlist functionality
- Product reviews and ratings
- Payment gateway integration
- Order tracking
- Push notifications
- Offline support

## License

This project is created for educational purposes and demonstration of SwiftUI and MVVM architecture patterns.



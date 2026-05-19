# Walkthrough - Detail Pages Implementation

I have implemented the detail pages for Home (Restaurant/Food), Order, Profile, and Chat, along with a complete Cart and Checkout flow.

## 1. Core Theme
I created a `CoreTheme` (`lib/core/theme/core_theme.dart`) to ensure a consistent, modern, and soft look across the new pages.
- **Primary Color**: Soft Green (`#6AB29B`)
- **Secondary Color**: Soft Orange (`#FFB74D`)
- **Background**: Very Light Grey (`#F8F9FA`)
- **Typography**: Modern font with clean weights.

## 2. New Pages Created

### Home Detail
- **Restaurant Detail Page**: Shows restaurant image, info, menu list, and a floating checkout summary.
  - *Location*: `lib/features/home_user/presentation/pages/restaurant_detail_page.dart`

### Order Flow
- **Cart Page**: Lists selected items with quantity controls and price summary.
  - *Location*: `lib/features/cart/presentation/pages/cart_page.dart`
- **Checkout Page**: Address selection, payment method (e.g., GoPay), and final order summary.
  - *Location*: `lib/features/cart/presentation/pages/checkout_page.dart`
- **Payment Page**: Simulates payment processing and shows success message with options to track order or go home.
  - *Location*: `lib/features/cart/presentation/pages/payment_page.dart`
- **Order Detail Page**: Shows real-time tracking (Cooking -> On the way -> Arrived), driver info, and order items.
  - *Location*: `lib/features/order/presentation/pages/order_detail_user_page.dart`

### Chat
- **Chat Detail Page**: A modern chat interface with message bubbles and input field.
  - *Location*: `lib/features/chat/presentation/pages/chat_detail_page.dart`

### Profile
- **Edit Profile Page**: Allows users to update their photo, name, email, and phone number.
  - *Location*: `lib/features/profile/presentation/pages/edit_profile_page.dart`

### Address
- **Address Selection Page**: Interactive map restricted to Menes/Pandeglang areas. Validates user location against allowed server zones.
  - *Location*: `lib/features/address/presentation/pages/address_selection_page.dart`

## 3. Navigation Updates
I have updated `MyRouter` (`lib/routes/my_router.dart`) and the sidebar/bottom nav pages to link to these new detail pages:
- **HomeUsers**: Clicking a food item opens `RestaurantDetailPage`.
- **OrderPage**: Clicking an active order or "Lacak Pesanan" opens `OrderDetailUserPage`.
- **ChatPage**: Clicking a chat item opens `ChatDetailPage`.
- **ProfilePage**: Clicking the edit icon opens `EditProfilePage`.
- **CheckoutPage**: Clicking the address section opens `AddressSelectionPage`.

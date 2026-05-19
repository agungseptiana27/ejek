import 'package:go_router/go_router.dart';
import 'package:my_ca/features/auth/presentation/pages/login_page.dart';
import 'package:my_ca/features/driver/presentation/pages/driver_main_page.dart';
import 'package:my_ca/features/merchant/presentation/pages/merchant_main_page.dart';
import 'package:my_ca/features/merchant/presentation/pages/merchant_order_detail_page.dart';
import 'package:my_ca/features/home_user/presentation/pages/restaurant_detail_page.dart';
import 'package:my_ca/features/cart/presentation/pages/cart_page.dart';
import 'package:my_ca/features/cart/presentation/pages/checkout_page.dart';
import 'package:my_ca/features/cart/presentation/pages/payment_page.dart';
import 'package:my_ca/features/chat/presentation/pages/chat_detail_page.dart';
import 'package:my_ca/features/pesanan/presentation/pages/pesanan_detail_user_page.dart';
import 'package:my_ca/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:my_ca/features/home_user/presentation/pages/home_users.dart';
import 'package:my_ca/features/address/presentation/pages/address_selection_page.dart';

class MyRouter {
  /// sementara simulasi login
  static bool isLoggedIn = false;

  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isLoginPage = state.uri.path == '/login';

      if (!isLoggedIn && !isLoginPage) {
        return '/login';
      }

      if (isLoggedIn && isLoginPage) {
        return '/home/customer';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(
        path: '/home/customer',
        builder: (context, state) => const HomeUsers(),
      ),
      GoRoute(
        path: '/home/driver',
        builder: (context, state) => const DriverMainPage(),
      ),
      GoRoute(
        path: '/home/merchant',
        builder: (context, state) => const MerchantMainPage(),
      ),
      GoRoute(
        path: '/merchant/order-detail',
        builder: (context, state) => const MerchantOrderDetailPage(),
      ),
      GoRoute(
        path: '/restaurant/detail',
        builder: (context, state) => const RestaurantDetailPage(),
      ),
      GoRoute(path: '/cart', builder: (context, state) => const CartPage()),
      GoRoute(
        path: '/checkout',
        builder: (context, state) => const CheckoutPage(),
      ),
      GoRoute(
        path: '/payment',
        builder: (context, state) => const PaymentPage(),
      ),
      GoRoute(
        path: '/pesanan/detail',
        builder: (context, state) => const PesananDetailUserPage(),
      ),
      GoRoute(
        path: '/chat/detail',
        builder: (context, state) =>
            const ChatDetailPage(), // Note: Make sure to import this
      ),
      GoRoute(
        path: '/profile/edit',
        builder: (context, state) => const EditProfilePage(),
      ),
      GoRoute(
        path: '/address/select',
        builder: (context, state) => const AddressSelectionPage(),
      ),
    ],
  );
}

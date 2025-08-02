import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../screens/home_screen.dart';
import '../screens/product_detail_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/checkout_screen.dart';
import '../screens/order_success_screen.dart';
import '../screens/admin_screen.dart';

class AppRouter {
  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/product/:id',
          builder: (context, state) {
            final productId = state.pathParameters['id']!;
            return ProductDetailScreen(productId: productId);
          },
        ),
        GoRoute(
          path: '/cart',
          builder: (context, state) => const CartScreen(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
          redirect: (context, state) {
            final authProvider =
                Provider.of<AuthProvider>(context, listen: false);
            if (!authProvider.isAuthenticated) {
              return '/login';
            }
            return null;
          },
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: '/checkout',
          builder: (context, state) => const CheckoutScreen(),
          redirect: (context, state) {
            final authProvider =
                Provider.of<AuthProvider>(context, listen: false);
            if (!authProvider.isAuthenticated) {
              return '/login';
            }
            return null;
          },
        ),
        GoRoute(
          path: '/order-success',
          builder: (context, state) => const OrderSuccessScreen(),
        ),
        GoRoute(
          path: '/admin',
          builder: (context, state) => const AdminScreen(),
          redirect: (context, state) {
            final authProvider =
                Provider.of<AuthProvider>(context, listen: false);
            if (!authProvider.isAuthenticated || !authProvider.isAdmin) {
              return '/';
            }
            return null;
          },
        ),
      ],
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';
import 'package:wust_os_digital/features/auth/presentation/screens/login_screen.dart';
import 'package:wust_os_digital/features/auth/presentation/screens/register_screen.dart';
import 'package:wust_os_digital/features/home/presentation/screens/home_screen.dart';
import 'package:wust_os_digital/features/service_order/presentation/screens/credit_purchase_screen.dart';
import 'package:wust_os_digital/features/service_order/presentation/screens/order_detail_screen.dart';
import 'package:wust_os_digital/features/service_order/presentation/screens/wizard/os_wizard_scaffold.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final user = ref.watch(authNotifierProvider);

  return GoRouter(
    initialLocation: user != null ? AppRoutes.home : AppRoutes.login,
    redirect: (context, state) {
      final loggedIn = ref.read(authNotifierProvider) != null;
      final onAuth = state.matchedLocation == AppRoutes.login ||
          state.matchedLocation == AppRoutes.register;

      if (!loggedIn && !onAuth) return AppRoutes.login;
      if (loggedIn && onAuth) return AppRoutes.home;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: 'register',
        builder: (_, _) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (_, _) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.newOrder,
        name: 'new-order',
        builder: (_, _) => const OsWizardScaffold(),
      ),
      GoRoute(
        path: '${AppRoutes.orders}/:id',
        name: 'order-detail',
        builder: (_, state) => OrderDetailScreen(orderId: int.parse(state.pathParameters['id']!)),
      ),
      GoRoute(
        path: AppRoutes.credits,
        name: 'credits',
        builder: (_, _) => const CreditPurchaseScreen(),
      ),
    ],
  );
});

abstract final class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String newOrder = '/orders/new';
  static const String orders = '/orders';
  static const String credits = '/credits';
}

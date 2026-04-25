import 'package:flutter/material.dart';

import '../models/product.dart';
import '../screens/auth/forgot_password_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/sign_out_screen.dart';
import '../screens/cart/cart_screen.dart';
import '../screens/cart/checkout_screen.dart';
import '../screens/catalog/product_details_screen.dart';
import '../screens/catalog/product_list_screen.dart';
import '../screens/try_on/ar_fitting_room_screen.dart';
import '../screens/story/atelier_story_screen.dart';
import '../screens/concierge/concierge_screen.dart';
import '../screens/debug/debug_routes_screen.dart';
import '../screens/membership/membership_screen.dart';
import '../screens/vault/vault_screen.dart';
import '../screens/shell/main_shell.dart';

class AppRoutes {
  static const login = '/login';
  static const forgotPassword = '/forgot-password';
  static const register = '/register';
  static const signOut = '/signout';
  static const story = '/story';
  static const shell = '/';

  static const productList = '/products';
  static const productDetails = '/product';
  static const arFittingRoom = '/ar';
  static const vault = '/vault';
  static const concierge = '/concierge';
  static const membership = '/membership';

  static const cart = '/cart';
  static const checkout = '/checkout';

  /// Debug-only hub to open any screen (see [DebugRoutesScreen]).
  static const debugRoutes = '/debug-routes';
}

class ProductListArgs {
  const ProductListArgs({required this.category});
  final String category;
}

class ProductDetailsArgs {
  const ProductDetailsArgs({required this.product});
  final Product product;
}

class ArFittingRoomArgs {
  const ArFittingRoomArgs({required this.product});
  final Product product;
}

class ShellArgs {
  const ShellArgs({this.initialIndex = 0});
  final int initialIndex;
}

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoutes.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case AppRoutes.signOut:
        return MaterialPageRoute(builder: (_) => const SignOutScreen());
      case AppRoutes.story:
        return MaterialPageRoute(builder: (_) => const AtelierStoryScreen());
      case AppRoutes.shell:
        final args = settings.arguments as ShellArgs?;
        return MaterialPageRoute(
          builder: (_) => MainShell(initialIndex: args?.initialIndex ?? 0),
        );
      case AppRoutes.productList:
        final args = settings.arguments as ProductListArgs?;
        return MaterialPageRoute(
          builder: (_) => ProductListScreen(category: args?.category ?? 'All'),
        );
      case AppRoutes.productDetails:
        final args = settings.arguments as ProductDetailsArgs;
        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(product: args.product),
        );
      case AppRoutes.arFittingRoom:
        final args = settings.arguments as ArFittingRoomArgs;
        return MaterialPageRoute(
          builder: (_) => ArFittingRoomScreen(product: args.product),
        );
      case AppRoutes.vault:
        return MaterialPageRoute(builder: (_) => const VaultScreen());
      case AppRoutes.concierge:
        return MaterialPageRoute(builder: (_) => const ConciergeScreen());
      case AppRoutes.membership:
        return MaterialPageRoute(builder: (_) => const MembershipScreen());
      case AppRoutes.cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case AppRoutes.checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutScreen());
      case AppRoutes.debugRoutes:
        return MaterialPageRoute(builder: (_) => const DebugRoutesScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Unknown route: ${settings.name}'),
            ),
          ),
        );
    }
  }
}


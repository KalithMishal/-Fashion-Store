import 'package:flutter/material.dart';

import '../../state/app_scope.dart';
import 'cart_contents.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = AppScope.of(context).cart;

    return Scaffold(
      body: CartContents(cart: cart, showCheckoutButton: true),
    );
  }
}


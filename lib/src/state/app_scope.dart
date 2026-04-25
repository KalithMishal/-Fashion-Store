import 'package:flutter/material.dart';

import 'cart_controller.dart';

class AppScope extends InheritedWidget {
  AppScope({super.key, required super.child})
      : cart = CartController(),
        super();

  final CartController cart;

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found in widget tree');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) => false;
}


import 'package:flutter/material.dart';

import '../routing/app_router.dart';
import '../state/app_scope.dart';
import '../theme/app_theme.dart';

class FashionStoreApp extends StatelessWidget {
  const FashionStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScope(
      child: MaterialApp(
        title: 'ATELIER',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: ThemeMode.dark,
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: AppRoutes.login,
      ),
    );
  }
}


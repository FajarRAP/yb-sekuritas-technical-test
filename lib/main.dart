import 'package:flutter/material.dart';

import 'core/presentation/widgets/internet_status_indicator.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'service_locator.dart';

void main() {
  setupServiceLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      builder: (context, child) {
        return Directionality(
          textDirection: .ltr,
          child: Stack(
            children: [
              if (child != null) child,
              const Positioned(
                top: 48,
                right: 24,
                child: InternetStatusIndicator(),
              ),
            ],
          ),
        );
      },
      title: 'News App - Tech Test',
      theme: appTheme,
      routerConfig: AppRouter.router,
    );
  }
}

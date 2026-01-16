import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/presentation/cubit/internet_cubit.dart';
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
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => getIt<InternetCubit>())],
      child: MaterialApp.router(
        builder: (context, child) {
          return Directionality(
            textDirection: .ltr,
            child: Stack(
              children: [
                if (child != null) child,
                const InternetStatusIndicator(),
              ],
            ),
          );
        },
        title: 'YB News',
        theme: appTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}

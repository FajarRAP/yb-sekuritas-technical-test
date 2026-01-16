import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/cubit/login/login_cubit.dart';
import '../../features/auth/presentation/cubit/register/register_cubit.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../service_locator.dart';
import 'routes_name.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  const AppRouter._();

  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/login',
    routes: [
      _buildRouteWithCubit<LoginCubit>(
        path: '/login',
        name: Routes.login,
        child: (state) => const LoginPage(),
      ),
      _buildRouteWithCubit<RegisterCubit>(
        path: '/register',
        name: Routes.register,
        child: (state) => const RegisterPage(),
      ),
    ],
  );

  static GoRoute
  _buildRouteWithCubit<T extends StateStreamableSource<Object?>>({
    GlobalKey<NavigatorState>? parentNavigatorKey,
    required String path,
    required String name,
    List<RouteBase> routes = const [],
    required Widget Function(GoRouterState state) child,
  }) {
    return GoRoute(
      parentNavigatorKey: parentNavigatorKey,
      path: path,
      name: name,
      builder: (context, state) =>
          BlocProvider<T>(create: (context) => getIt<T>(), child: child(state)),
      routes: routes,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/cubit/login/login_cubit.dart';
import '../../features/auth/presentation/cubit/register/register_cubit.dart';
import '../../features/auth/presentation/cubit/verify_otp/verify_otp_cubit.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/otp_page.dart';
import '../../features/auth/presentation/pages/profile_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/news/domain/entities/news_entity.dart';
import '../../features/news/presentation/cubit/news_list/news_list_cubit.dart';
import '../../features/news/presentation/pages/bookmarked_news_page.dart';
import '../../features/news/presentation/pages/news_detail_page.dart';
import '../../features/news/presentation/pages/news_page.dart';
import '../../service_locator.dart';
import '../presentation/widgets/scaffold_with_bottom_navbar.dart';
import '../utils/typedefs.dart';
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
      _buildRouteWithCubit<VerifyOtpCubit>(
        path: '/otp',
        name: Routes.otp,
        child: (state) {
          final extras = state.extra as JsonMap;
          final email = extras['email'] as String;
          final type = extras['type'] as String;

          return OtpPage(email: email, type: type);
        },
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) =>
            ScaffoldWithBottomNavbar(child: child),
        routes: [
          _buildRouteWithCubit<NewsListCubit>(
            path: '/news',
            name: Routes.news,
            child: (state) => const NewsPage(),
            routes: [
              GoRoute(
                parentNavigatorKey: _rootNavigatorKey,
                path: 'detail',
                name: Routes.newsDetail,
                builder: (context, state) =>
                    NewsDetailPage(news: state.extra as NewsEntity),
              ),
            ],
          ),
          GoRoute(
            path: '/bookmark',
            name: Routes.bookmark,
            builder: (context, state) => const BookmarkedNewsPage(),
          ),
          GoRoute(
            path: '/profile',
            name: Routes.profile,
            builder: (context, state) => const ProfilePage(),
          ),
        ],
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

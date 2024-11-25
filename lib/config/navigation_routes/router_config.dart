import 'package:daiv/main.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  initialLocation: Routes.root,
  routes: [
    GoRoute(
      path: Routes.root,
      builder: (context, state) => const MyApp(),
    ),
  ],
);

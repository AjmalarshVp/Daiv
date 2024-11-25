import 'package:daiv/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  initialLocation: Routes.root,
  routes: [
    GoRoute(
      path: Routes.root,
      builder: (context, state) => const HomeScreen(),
    ),
  ],
);

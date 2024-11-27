import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:go_router/go_router.dart';

import '../../module/boarding/presentation/screens/boarding_screen.dart';

final router = GoRouter(
  initialLocation: Routes.root,
  routes: [
    GoRoute(
      path: Routes.root,
      builder: (context, state) => HomeScreen(),
    ),
  ],
);

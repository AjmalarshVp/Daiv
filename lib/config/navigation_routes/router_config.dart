import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/authentication/presentation/screens/authentication_screen.dart';
import 'package:daiv/module/authentication/presentation1/screens/sign_up_screen.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  initialLocation: Routes.root,
  routes: [
    GoRoute(
      path: Routes.root,
      builder: (context, state) => HomeScreen(),
    ),
     GoRoute(
      path: Routes.signupScreen,
      builder: (context, state) => const SignUpScreen(),
    ),
  ]
);
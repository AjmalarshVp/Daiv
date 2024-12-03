import 'package:daiv/module/authentication/presentation/screens/authentication_screen.dart';
import 'package:daiv/module/authentication/presentation/screens/login_success_screen.dart';
import 'package:daiv/module/community_screen/presentation/screen/community_screen.dart';
import 'package:daiv/module/home_screen/presentation/screen/home_screen.dart';
import 'package:daiv/module/language/presentation/screens/splash_language_screen.dart';
import 'package:daiv/module/main_tab/presentation/screen/main_tab.dart';
import 'package:daiv/module/quiz/presentation/screens/quiz_landing_page.dart';
import 'package:daiv/module/quiz/presentation/screens/quiz_screen.dart';
import 'package:daiv/module/registration/presentation/screens/registration_screen.dart';
import 'package:daiv/module/splash_screen/presentation/screen/splash_screen.dart';
import 'package:daiv/module/temple/presentation/screens/create_temple/presentation/screens/create_temple_screen.dart';
import 'package:daiv/module/temple/presentation/screens/temple_screen.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:go_router/go_router.dart';

import '../../module/community_screen/presentation/screen/community_details.dart';
import '../../module/community_screen/presentation/screen/community_info.dart';
import '../../module/community_screen/presentation/screen/painter.dart';

final router = GoRouter(
  initialLocation: Routes.root,
  routes: [
    GoRoute(
      path: Routes.root,
      builder: (context, state) => HomeScreen(),
    ),
    GoRoute(
      path: Routes.showCaseCreateTempleScreen,
      builder: (context, state) => const ShowCaseCreateTempleScreen(),
      builder: (context, state) => const MainTab(),),
       GoRoute(
      path: Routes.quizScreen,
      builder: (context, state) => const QuizLandingPage(),
    ),
    GoRoute(
      path: Routes.authenticationScreen,
      builder: (context, state) => const AuthenticationScreen(),
    ),
    GoRoute(
      path: Routes.loginSuccessScreen,
      builder: (context, state) => const LoginSuccessScreen(),
    ),
    GoRoute(
      path: Routes.registrationScreen,
      builder: (context, state) => const RegistrationScreen(),
    ),
    GoRoute(
      path: Routes.splashLanguageScreen,
      builder: (context, state) => const SplashLanguageScreen(),
    ),
    GoRoute(
      path: Routes.showCaseCreateTempleScreen,
      builder: (context, state) => const ShowCaseCreateTempleScreen(),
    ),
    GoRoute(
      path: Routes.templeScreen,
      builder: (context, state) => const TempleScreen(),
    ),
    GoRoute(
      path: Routes.quizLandingPage,
      builder: (context, state) => const QuizLandingPage(),
    ),
    GoRoute(
      path: Routes.quizScreen,
      builder: (context, state) => const QuizScreen(),
    ),
  ],
);

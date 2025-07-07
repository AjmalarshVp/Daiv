import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/theme.dart';
import 'package:daiv/module/language/presentation/bloc/change_language_bloc.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/temple/model/local_temple.dart';
import 'package:daiv/utils/size_util.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'core/network/auth_service.dart';
import 'firebase_options.dart';
import 'module/store/cart/domain/repositories/cart_api_impl.dart';
import 'module/store/cart/presentation/bloc/cart_bloc.dart';
import 'module/store/cart/presentation/bloc/price_update/priceupdate_bloc.dart';
import 'module/temple/model/local_temple.g.dart';
import 'module/temple/presentation/screens/create_temple/presentation/screens/create_temple_screen2.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint('Handling a background message ${message.messageId}');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AuthService.initialize();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  // fvp.registerWith();
  await Hive.initFlutter();
  Hive.registerAdapter(LocalTempleAdapter());
  await Hive.openBox<LocalTemple>('localTemple');
  await Hive.openBox<List<int>>('selectionBox');
  appDir = await getApplicationDocumentsDirectory();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SizeUtil.init(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider<ChangeLanguageBloc>(
          create: (context) => ChangeLanguageBloc()
            ..add(CheckIfAlreadySelectedLocaleExistsEvent()),
        ),
        BlocProvider(
          create: (context) =>
              ProfileBloc(profileRepository: ProfileRepository()),
        ),
        BlocProvider(create: (_) => CartBloc(cartApi: CartApiImpl())),
        BlocProvider(
          create: (context) => PriceupdateBloc(),
        ),
      ],
      child: BlocBuilder<ChangeLanguageBloc, ChangeLanguageState>(
        builder: (context, state) {
          if (state is NewLanguageSelectedState) {
            return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.0)),
              child: MaterialApp.router(
                locale: state.locale,
                themeMode: ThemeMode.light,
                theme: themeData,
                debugShowCheckedModeBanner: false,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                routerConfig: router,
              ),
            );
          }
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(1.0),
            ),
            child: MaterialApp.router(
              locale: const Locale('en'),
              routerConfig: router,
              debugShowCheckedModeBanner: false,
              theme: themeData,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
            ),
          );
        },
      ),
    );
  }
}

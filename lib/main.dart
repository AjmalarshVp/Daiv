import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/theme.dart';
import 'package:daiv/utils/size_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'module/seva/presentation/widgets/changenotifier.dart';
import 'module/seva/presentation/widgets/seva_dropdown_widget.dart';
import 'package:provider/provider.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
      MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => TextFieldStateNotifier()),
          ],
      child: const MyApp())
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SizeUtil.init(context);

    return MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: const TextScaler.linear(1.0)),
      child: MaterialApp.router(
        routerConfig: router,
        debugShowCheckedModeBanner: false,
        theme: themeData,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
      ),
    );
  }
}

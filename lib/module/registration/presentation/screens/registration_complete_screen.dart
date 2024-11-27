import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RegistrationCompleteScreen extends StatefulWidget {
  const RegistrationCompleteScreen({super.key});

  @override
  State<RegistrationCompleteScreen> createState() =>
      _RegistrationCompleteScreenState();
}

class _RegistrationCompleteScreenState
    extends State<RegistrationCompleteScreen> {
  @override
  void initState() {
    // if (mounted) {
    //   Future.delayed(const Duration(seconds: 3))
    //       .whenComplete(() => context.push(Routes.mainTab));
    // }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalizations = AppLocalizations.of(context)!;
    return CustomScaffold(
      body: Center(
        child: TextWidget(
            textContent: '"{appLocalizations.welcomeWorldOfRK}"',
            tStyle: theme.extension<TextStyleThemeExtension>()!.semiBold24!),
      ),
    );
  }
}

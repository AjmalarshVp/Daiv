import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/data/args/details_args_screen.dart';
import 'package:daiv/module/seva/data/args/new_details_screen_args.dart';
import 'package:daiv/module/seva/presentation/args/add_seva_details_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NewDetailsScreen extends StatefulWidget {
  const NewDetailsScreen({super.key, required this.args});

  final SevaAddDetailsArgs args;

  @override
  State<NewDetailsScreen> createState() => _NewDetailsScreenState();
}

class _NewDetailsScreenState extends State<NewDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return NewDetailsWidget(
      args: widget.args,
    );
  }
}

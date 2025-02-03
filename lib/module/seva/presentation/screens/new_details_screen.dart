import 'package:daiv/module/seva/data/new_details_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class NewDetailsScreen extends StatelessWidget {
  const NewDetailsScreen({super.key, required this.args});
  final NewDetailsScreenArgs args;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(title:
        appLocalization.enterDetails),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: NewDetailsWidget(args: args),
      ),
    );
  }
}

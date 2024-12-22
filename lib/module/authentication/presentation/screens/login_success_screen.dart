import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/registration/presentation/screens/arguments/registration_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:go_router/go_router.dart';

class LoginSuccessScreen extends StatelessWidget {
  const LoginSuccessScreen({super.key, required this.args});
  final RegistrationScreenArgs args;

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3)).then((onValue) {
      if (context.mounted) {
        if (args.needRegister) {
          context.push(Routes.registrationScreen,
              extra: RegistrationScreenArgs(
                phoneNumber: args.phoneNumber,
                needRegister: args.needRegister,
              ));
        } else {
          context.push(
            Routes.mainTab,
          );
        }
      }
    });
    final theme = Theme.of(context);
    return CustomScaffold(
      appBar: CustomAppBar(title: ''),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              AssetsPath.signupSuccessBg,
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            100.hGap,
            TextWidget(
              textContent: 'Congratulations Verification Successful!',
              tStyle: theme
                  .extension<TextStyleThemeExtension>()!
                  .bold28PrimaryColor!
                  .copyWith(
                    color: Colors.black,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

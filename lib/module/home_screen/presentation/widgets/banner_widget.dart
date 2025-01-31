import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreenBannerWidget extends StatelessWidget {
  const HomeScreenBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      padding: EdgeInsets.only(left: 15.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xffAE6F29),
        ),
      ),
      height: 195.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 90.h,
                width: 230.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '"${appLocalization.lookingForBlessings}',
                      style: theme
                          .extension<TextStyleThemeExtension>()
                          ?.bold18!
                          .copyWith(
                            color: Colors.black,
                          ),
                    ),
                    Text(
                      '${appLocalization.bookASeva}"',
                      style: theme
                          .extension<TextStyleThemeExtension>()
                          ?.medium12!
                          .copyWith(
                            color: Colors.black,
                          ),
                    ),
                  ],
                ),
              ),
              BlocProvider(
                create: (context) => SevaBloc(SevaRepositoryImpl())
                  ..add(GetAllExploreTempleEvent()),
                child: BlocBuilder<SevaBloc, SevaState>(
                  builder: (context, state) {
                    return CommonElevatedButton(
                      onPressed: () {
                        if (state is ExploreTempleDataFetchedState) {
                          context.push(Routes.allExploreTempleScreen,
                              extra: state.templeExplores);
                        }
                      },
                      shadow: true,
                      label: appLocalization.exploreSevaBooking,
                      width: 185.w,
                      height: 40.h,
                      labelTStyle:
                          const TextStyle(color: Colors.white, fontSize: 12),
                    );
                  },
                ),
              )
            ],
          ),
          Image.asset(
            AssetsPath.homeBanner,
            height: 160.h,
          ),
        ],
      ),
    );
  }
}

import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/home_screen/presentation/widgets/banner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/module/home_screen/presentation/widgets/divine_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/flower_widgets.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spinner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spiritual_service_widget.dart';
import 'package:daiv/module/profile/data/domain/profile_repository_impl.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_bloc.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_event.dart';
import 'package:daiv/module/profile/presentation/screens/bloc/edit_profile_state.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/curr_user_model.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../store/cart/presentation/bloc/cart_bloc.dart';
import '../widgets/home_category_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.needBack = false});

  final bool needBack;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final ProfileBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(FetchUserProfileEvent());
  }

  String userName = '';
  String profileImage = '';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final appLocalizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => _bloc,
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is UserProfileFetchedState) {
            userName = state.userProfile.fullName ?? '';
            profileImage = state.userProfile.profilePicturePath ?? '';
            UserDetails.setUserDetails(
              name: userName,
              email: '',
              phoneNumber: state.userProfile.phoneNumber ?? '',
              currLanguage: '',
              image: profileImage ?? '',
            );
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            appBar: CustomAppBar(
              title: '',
              leadingWidth: widget.needBack ? null : 190.w,
              leadingWidget: widget.needBack
                  ? null
                  : GestureDetector(
                      onTap: () {
                        context.push(Routes.profileLandingPage);
                      },
                      child: Row(
                        children: [
                          BlocBuilder<ProfileBloc, ProfileState>(
                            builder: (context, state) {
                              if (state is UserProfileFetchedState) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    10.wGap,
                                    if (state.userProfile.profilePicturePath !=
                                        null)
                                      CircleAvatar(
                                        radius: 23,
                                        backgroundImage: NetworkImage(state
                                            .userProfile.profilePicturePath),
                                      )
                                    else
                                      const CircleAvatar(
                                        radius: 23,
                                        backgroundImage:
                                            AssetImage(AssetsPath.daivLogo),
                                      ),
                                  ],
                                );
                              }
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  10.wGap,
                                  const CircleAvatar(
                                    radius: 23,
                                    backgroundImage:
                                        AssetImage(AssetsPath.daivLogo),
                                  ),
                                ],
                              );
                            },
                          ),
                          10.wGap,
                          BlocBuilder<ProfileBloc, ProfileState>(
                            builder: (context, state) {
                              if (state is UserProfileFetchedState) {
                                return Text(
                                  "Hi, ${state.userProfile.fullName ?? ''}",
                                  style: Theme.of(context)
                                      .extension<TextStyleThemeExtension>()
                                      ?.medium16!
                                      .copyWith(
                                        color: Colors.black,
                                      ),
                                );
                              }
                              return Text(
                                "Hi, ",
                                style: Theme.of(context)
                                    .extension<TextStyleThemeExtension>()
                                    ?.medium16!
                                    .copyWith(
                                      color: Colors.black,
                                    ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
              notificationIcon: true,
              searchIcon: true,
              cartIcon: true,
              // action: [
              //   GestureDetector(
              //       onTap: () {
              //         context.push(Routes.globalSearchScreen);
              //       },
              //       child: CustomSvgIcons(icon: SvgIcons.searchIcon)),
              //   15.wGap,
              //   CustomSvgIcons(icon: SvgIcons.notificationIcon),
              //   15.wGap,
              // ],
            ),
            body: SafeArea(
              child: Stack(
                children: [
                  Container(
                    height: size.height,
                    width: size.width,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(
                            AssetsPath.homeBg,
                          ),
                          fit: BoxFit.fill),
                    ),
                  ),
                  SingleChildScrollView(
                    child: BlocProvider(
                      create: (BuildContext context) =>
                          CartBloc(cartApi: CartApiImpl())..add(GetCart()),
                      child: BlocBuilder<CartBloc, CartState>(
                        builder: (context, state) {
                          return Column(
                            children: [
                              const FlowerWidgets(),
                              const HomeScreenBannerWidget(),
                              const CreateTempleWidget(),
                              const SpinnerWidget(),
                              HomeCategoryWidgets(),
                              const DivineWidget(),
                              const SpiritualServiceWidget()
                              // const HomeProductView(),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

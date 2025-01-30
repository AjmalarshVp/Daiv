import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/home_screen/presentation/widgets/banner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/module/home_screen/presentation/widgets/divine_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/flower_widgets.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spinner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spiritual_service_widget.dart';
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
  @override
  void initState() {
    super.initState();
  }

  String userName = '';
  String profileImage = '';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is UserProfileLoadedState) {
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
                      context.push(Routes.profileLandingPage).then((v) {
                        if (context.mounted) {
                          context
                              .read<ProfileBloc>()
                              .add(FetchUserProfileEvent());
                        }
                      });
                    },
                    child: BlocBuilder<ProfileBloc, ProfileState>(
                      builder: (context, state) {
                        if (state is UserProfileLoadedState) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              10.wGap,
                              if (state.userProfile.profilePicturePath != null)
                                CircleAvatar(
                                  radius: 23,
                                  backgroundImage: NetworkImage(
                                      state.userProfile.profilePicturePath),
                                )
                              else
                                const CircleAvatar(
                                  radius: 23,
                                  backgroundImage:
                                      AssetImage(AssetsPath.daivLogo),
                                ),
                              10.wGap,
                              Text(
                                "Hi, ${state.userProfile.fullName ?? ''}",
                                style: Theme.of(context)
                                    .extension<TextStyleThemeExtension>()
                                    ?.medium16!
                                    .copyWith(
                                      color: Colors.black,
                                    ),
                              )
                            ],
                          );
                        }
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            10.wGap,
                            const CircleAvatar(
                              radius: 23,
                              backgroundImage: AssetImage(AssetsPath.daivLogo),
                            ),
                            10.wGap,
                            Text(
                              "Hi, ",
                              style: Theme.of(context)
                                  .extension<TextStyleThemeExtension>()
                                  ?.medium16!
                                  .copyWith(
                                    color: Colors.black,
                                  ),
                            )
                          ],
                        );
                      },
                    ),
                  ),
            notificationIcon: true,
            searchIcon: true,
            cartIcon: false,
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
    );
  }
}

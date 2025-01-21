import 'dart:convert';
import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/home_screen/presentation/widgets/banner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/module/home_screen/presentation/widgets/divine_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spinner_widget.dart';
import 'package:daiv/module/media/presentation/screens/music/data/music_model.dart';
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
import '../widgets/product_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final jsonString =
      '''  [    {            "id": 1,            "title": "bombe",            "thumbnailUrl":"https://t4.ftcdn.net/jpg/05/97/92/25/360_F_597922554_NchpW6uj35RPOI4yeJeT4ElPxIHbHJlx.jpg",             "songUrl": "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",            "karaokeUrl": null,            "albumThumbnailUrl": "https://cubera-rk-fandom-dev.s3.ap-south-1.amazonaws.com/song-service/albums/user_id_1/dr-rajkumar.jpg?response-content-disposition=attachment%3B%20filename%20%3D%22dr-rajkumar.jpg%22&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20241205T103553Z&X-Amz-SignedHeaders=host&X-Amz-Expires=360&X-Amz-Credential=AKIAYS2NUZZMUMHQWW3E%2F20241205%2Fap-south-1%2Fs3%2Faws4_request&X-Amz-Signature=fb2a96b149b2c2a566f55dea07d7fce224c8fe3688439e515201ff53b91f161e",            "albumName": "zara album",            "artistName": "pen artist",            "artistThumbnailUrl": "https://cubera-rk-fandom-dev.s3.ap-south-1.amazonaws.com/song-service/artists/user_id_1/dr-rajkumar%5B2%5D.jpg?response-content-disposition=attachment%3B%20filename%20%3D%22dr-rajkumar%5B2%5D.jpg%22&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20241205T103553Z&X-Amz-SignedHeaders=host&X-Amz-Expires=360&X-Amz-Credential=AKIAYS2NUZZMUMHQWW3E%2F20241205%2Fap-south-1%2Fs3%2Faws4_request&X-Amz-Signature=c57084d04be0661e532bd67bd8b2619f57ed42d6ac6541e9163e0a5463650383",            "songDuration": 0,            "createdBy": 1,            "createdAt": "2024-11-08T12:11:34.951679Z",            "updatedAt": "2024-11-08T12:11:34.951679Z",            "active": true        }  ]  ''';
  List<Song> songs = [];
  late final ProfileBloc _bloc;
  @override
  void initState() {
    super.initState();
    _bloc = ProfileBloc(profileRepository: ProfileRepository())
      ..add(FetchUserProfileEvent());
  }

  List<Song> parseSongs(String jsonString) {
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((jsonItem) => Song.fromJson(jsonItem)).toList();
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
                backGroundColor: Colors.white,
                leadingWidth: 190.w,
                leadingWidget: GestureDetector(
                  onTap: () {
                    context.push(Routes.profileLandingPage).then((v) {
                      _bloc.add(FetchUserProfileEvent());
                    });
                  },
                  child: Row(
                    children: [
                      10.wGap,
                      if (profileImage.isNotEmpty)
                        CircleAvatar(
                          radius: 23,
                          backgroundImage: NetworkImage(profileImage),
                        )
                      else
                        const CircleAvatar(
                          radius: 23,
                          backgroundImage: AssetImage(AssetsPath.daivLogo),
                        ),
                      10.wGap,
                      SizedBox(
                        width: 120.w,
                        child: Text(
                          "Hi, ${(UserDetails.instance?.name ?? '')}",
                          style: Theme.of(context)
                              .extension<TextStyleThemeExtension>()
                              ?.medium16!
                              .copyWith(
                                  color: Colors.black,
                                  overflow: TextOverflow.ellipsis),
                        ),
                      ),
                    ],
                  ),
                ),
                title: '',
                notificationIcon: true,
                searchIcon: true,
                cartIcon: true,
              ),
              body: Stack(
                children: [
                  Container(
                    height: size.height,
                    width: size.width,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(AssetsPath.bg),
                          fit: BoxFit.fitHeight),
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
                              SizedBox(
                                height: 97.h,
                                height: 107.h,
                              ),
                              Container(
                                height: 95.h,
                                width: double.infinity,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(AssetsPath.flower_wall),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              // Container(
                              //   height: 95.h,
                              //   width: double.infinity,
                              //   decoration: const BoxDecoration(
                              //     image: DecorationImage(
                              //       image: AssetImage(AssetsPath.flower_wall),
                              //       fit: BoxFit.cover,
                              //     ),
                              //   ),
                              // ),
                              GestureDetector(
                                onTap: () {},
                                child: const HomeScreenBannerWidget(),
                              ),
                              HomeCategoryWidgets(),
                              const SpinnerWidget(),
                              const HomeProductView(),
                              const DivineWidget(),
                              const CreateTempleWidget(),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ));
        },
      ),
    );
  }
}

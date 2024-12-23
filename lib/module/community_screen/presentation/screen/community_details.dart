import 'dart:ui';

import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glassmorphism_widgets/glassmorphism_widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/routes_name.dart';

class CommunityDetailsScreen extends StatefulWidget {
  const CommunityDetailsScreen({super.key, required this.community});
  final Content community;

  @override
  State<CommunityDetailsScreen> createState() => _CommunityDetailsScreenState();
}

class _CommunityDetailsScreenState extends State<CommunityDetailsScreen> {
  late CommunityBloc _communityBloc;

  @override
  void initState() {
    super.initState();
    _communityBloc = CommunityBloc(CommunityRepositoryImpl());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _communityBloc
        ..add(
          GetCommunityPostsEvent(
            widget.community.id.toString(),
          ),
        ),
      child: BlocConsumer<CommunityBloc, CommunityState>(
        listener: (context, state) {

        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      size: 18,
                    ),
                  ),
                  const CircleAvatar(
                    radius: 15,
                    backgroundImage: NetworkImage(
                      'https://media.istockphoto.com/id/516984446/photo/varanasi-burning-grounds-at-night.jpg?s=1024x1024&w=is&k=20&c=ZM0r_bfED-_NSK8aWXFpD5S4na2CPrzFghdTwN1hW58=',
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  const Text(
                    'Ganesha Community',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              centerTitle: true,
              backgroundColor: Colors.white,
              elevation: 0,
              actions: [
                CustomSvgIcons(icon: SvgIcons.notificationIcon),
                10.wGap,
                CustomSvgIcons(icon: SvgIcons.shareIcon, height: 16),
                10.wGap,
              ],
            ),
            body: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: 5, // Number of cards to display
              itemBuilder: (context, index) {
                return const CommunityCard();
              },
            ),
          );
        },
      ),
    );
  }
}

class CommunityCard extends StatelessWidget {
  const CommunityCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return GestureDetector(
      onTap: () {
        // context.push(Routes.communityInfo);
      },
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.42,
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                  bottomRight: Radius.circular(60),
                ),
                child: Image.network(
                  'https://via.placeholder.com/400x200',
                  height: MediaQuery.sizeOf(context).height * 0.2,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                bottom: 10,
                child: Container(
                  height: MediaQuery.sizeOf(context).height * 0.23,
                  width: double.maxFinite,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12),
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                    color: Colors.white,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      22.hGap,
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          GlassContainer(
                            border: 0,
                            blur: 7,
                            width: MediaQuery.sizeOf(context).width * 0.8,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(8),
                              child: Text(
                                "Uploaded on 24/10/2024",
                                style: style.regular14lightGrey,
                              ),
                            ),
                          ),
                          Positioned(
                            right: -20,
                            top: 5,
                            child: Row(
                              children: [
                                CustomSvgIcons(icon: SvgIcons.likeIcon),
                                5.wGap,
                                Text('12k', style: style.bold12),
                                15.wGap,
                                CustomSvgIcons(
                                  icon: SvgIcons.shareIcon,
                                  height: 17,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 5),
                            const Text(
                              'Kedarnath',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 5),
                            // Description
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.8,
                              child: const Text(
                                'We are thrilled to invite you to join us for our Annual Diwali Festival at Sri Radha Krishna Temple on Saturday',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CurvedGlassClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // Start from the top-left corner
    path.lineTo(0, size.height - 40);

    // Asymmetric curve: adjust control points for smoother curve
    path.quadraticBezierTo(
      size.width * 0.5, // Control point X
      size.height + 40, // Control point Y (push this higher for smoothness)
      size.width, // End point X
      size.height - 40, // End point Y
    );

    // Line to the top-right corner
    path.lineTo(size.width, 0);

    // Close the path to complete the shape
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true; // Ensures re-clipping on updates
  }
}

//community_info
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/data/temple_image_view_screen_args.dart'; // Import this
import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/border_gradient_button.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../widget/expandable_text.dart';

class CommunityInfoScreen extends StatefulWidget {
  const CommunityInfoScreen({super.key, required this.community});

  final Content community;

  @override
  State<CommunityInfoScreen> createState() => _CommunityInfoScreenState();
}

class _CommunityInfoScreenState extends State<CommunityInfoScreen> {
  List<String> templeImages = [];
  bool isJoined = false;
  bool isMute = false;
  bool _isSharing = false;

  @override
  void initState() {
    super.initState();
    isJoined = widget.community.join ?? false;
    _getTempleImages();
  }

  void _getTempleImages() {
    for (var i in widget.community.deityPhoto) {
      templeImages.add(i.filePath ?? '');
    }
    for (var i in widget.community.interiorPhoto) {
      templeImages.add(i.filePath ?? '');
    }
    for (var i in widget.community.exteriorPhoto) {
      templeImages.add(i.filePath ?? '');
    }
    for (var i in widget.community.eventsPhoto) {
      templeImages.add(i.filePath ?? '');
    }
  }

  void _showLeaveBottomSheet(BuildContext context, VoidCallback? onLeave) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        final appLocalization = AppLocalizations.of(context)!;

        return SizedBox(
          // heightFactor: 0.35,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60.w,
                  height: 5.h,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  appLocalization.areYouSureLeaveCommunity,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding:
                  EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                  child: Container(
                    height: 60.h,
                    child: BorderGradientButton(
                      txt: appLocalization.leaveChannel,
                      onTap: onLeave!,
                      width: 327.w,
                    ),
                  ),
                ),
                20.hGap,
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: CommonElevatedButton(
                    label: appLocalization.cancel,
                    textColor: Colors.black,
                    shadow: true,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (va, av) {
        context.pop(isJoined);
      },
      child: BlocProvider(
        create: (context) => CommunityBloc(CommunityRepositoryImpl()),
        child: CustomScaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(
            title: appLocalizations.communityInfo,
            titleStyle: style.bold16?.copyWith(
              fontFamily: "CabinetGrotesk",
              fontWeight: FontWeight.w500,
            ),
            onBackPressed: () {
              context.pop(isJoined);
            },
            addNewAction: [
              CustomSvgIcons(
                icon: SvgIcons.shareIcon, // Make sure you have a share icon
                onTap: () {
                  // Add your share functionality here
                  _shareCommunity();
                },
              ),
              15.wGap,
            ],
            // notificationIcon: true,
          ),
          body: Padding(
            padding: const EdgeInsets.only(top: 80.0),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            widget.community.templeThumbnail?.filePath ?? '',
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.community.templeName ?? '',
                          style: style.bold18?.copyWith(
                            fontFamily: "CabinetGrotesk",
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${widget.community.followerCount} ${appLocalizations
                              .members}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Visibility(
                    visible:
                    widget.community.templeHistory?.isNotEmpty ?? false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appLocalizations.historyOfTemple,
                          style: style.bold16?.copyWith(
                              fontFamily: "CabinetGrotesk",
                              fontWeight: FontWeight.w700,
                              fontSize: 20),
                        ),
                        const SizedBox(height: 8),
                        ExpandableText(
                          text: widget.community.templeHistory ?? '',
                          style: const TextStyle(fontSize: 16, height: 1.5),
                          textAlign: TextAlign.justify,
                          maxLines: 3,
                          readMoreText: 'Read More',
                          readLessText: 'Show Less',
                          linkColor: const Color(0xFFCD9738),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                  Visibility(
                    visible: widget.community.mythology?.isNotEmpty ?? false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appLocalizations.mythologyCaps,
                          style: style.bold16?.copyWith(
                              fontFamily: "CabinetGrotesk",
                              fontWeight: FontWeight.w700,
                              fontSize: 20),
                        ),
                        const SizedBox(height: 8),
                        ExpandableText(
                            text: widget.community.mythology ?? '',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Manrope',
                            ),
                            textAlign: TextAlign.justify,
                            maxLines: 3,
                            readMoreText: 'Read More',
                            readLessText: 'Show Less',
                            linkColor: const Color(0xFFCD9738)),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                  Text(
                    appLocalizations.media,
                    style: style.bold16?.copyWith(
                        fontFamily: "CabinetGrotesk",
                        fontWeight: FontWeight.w700,
                        fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: templeImages.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          context.push(
                            Routes.viewTempleImageScreen,
                            extra: TempleImageViewScreenArgs(
                              image: templeImages[index], // Current image
                              allImages: templeImages, // All images
                              templeThumbImage:
                              widget.community.templeThumbnail?.filePath ??
                                  '',
                              templeName: widget.community.templeName ?? '',
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: NetworkImage(templeImages[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  Container(
                    width: 364.w,
                    height: 57.h,
                    decoration: BoxDecoration(
                      border: Border.all(width: 1, color: Colors.grey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            appLocalizations.muteNotification,
                            style: style.bold16?.copyWith(
                              fontFamily: "CabinetGrotesk",
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Switch(
                            value: isMute,
                            // Use the state variable
                            onChanged: (val) {
                              setState(() {
                                isMute = val;
                              });
                            },
                            activeColor: const Color(0xFFffffff),
                            activeTrackColor:
                            const Color(0xFFCD9738).withOpacity(0.5),
                            inactiveThumbColor: const Color(0xFFCD9738),
                            inactiveTrackColor: Colors.grey.shade300,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(16.0),
            child: BlocConsumer<CommunityBloc, CommunityState>(
              listener: (context, state) {
                if (state is CommunityJoinedState) {
                  setState(() {
                    isJoined = state.isJoin;
                  });
                }
              },
              builder: (context, state) {
                return isJoined
                    ? Container(
                  width: 343,
                  height: 56,
                  child: GradientButton(
                    buttonText: appLocalizations.leaveChannel,
                    onPressed: () {
                      _showLeaveBottomSheet(
                        context,
                            () {
                          context.read<CommunityBloc>().add(
                            JoinCommunityEvent(
                                widget.community.id.toString()),
                          );
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                )
                    : CommonElevatedButton(
                  label: appLocalizations.join,
                  onPressed: () {
                    context.read<CommunityBloc>().add(JoinCommunityEvent(
                        widget.community.id.toString()));
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _shareCommunity() async {
    if (_isSharing) return;

    _isSharing = true;

    try {
      final shareText = 'Check out ${widget.community
          .templeName} community on Daiv App!\n\n'
          'Temple: ${widget.community.templeName}\n'
          'Members: ${widget.community.followerCount}\n'
          'Join the community to stay connected!';

      await Share.share(shareText);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to share'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } finally {
      // Reset the flag after sharing is complete - EXACT SAME PATTERN
      if (mounted) {
        setState(() {
          _isSharing = false;
        });
      }
    }
  }
}

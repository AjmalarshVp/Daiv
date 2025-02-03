import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/data/temple_image_view_screen_args.dart';
import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CommunityInfoScreen extends StatefulWidget {
  const CommunityInfoScreen({super.key, required this.community});

  final Content community;

  @override
  State<CommunityInfoScreen> createState() => _CommunityInfoScreenState();
}

class _CommunityInfoScreenState extends State<CommunityInfoScreen> {
  List<String> templeImages = [];
  bool isJoined = false;
  bool isMute = true;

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
      isScrollControlled: true, // Allows custom height for bottom sheet
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return FractionallySizedBox(
          heightFactor: 0.35, // 30% of the screen height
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
                // Gray Rectangle at the top center with rounded corners
                Container(
                  width: 60, // Width of the rectangle
                  height: 5, // Height of the rectangle
                  decoration: BoxDecoration(
                    color: Colors.grey, // Gray color
                    borderRadius: BorderRadius.circular(5), // Add radius here
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Are you sure you want to leave this community channel?",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 24),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.7), // Shadow color
                          spreadRadius: 3, // Spread of the shadow
                          blurRadius: 12, // How blurry the shadow is
                          offset: const Offset(
                              5, 0), // Position of the shadow (right side only)
                        ),
                      ],
                    ),
                    child: CommonElevatedButton(
                      label: "Leave",
                      bgColor: Colors.transparent,
                      // No need for a background color here
                      onPressed: onLeave,
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.7), // Shadow color
                          spreadRadius: 8, // Spread of the shadow
                          blurRadius: 15, // How blurry the shadow is
                          offset: const Offset(
                              0, 6), // Position of the shadow (x, y)
                        ),
                      ],
                    ),
                    child: CommonElevatedButton(
                      label: "Cancel",
                      bgColor: Colors.white,
                      textColor: Colors.black,
                      // textColor: Colors.black,
                      onPressed: () {
                        Navigator.pop(context); // Close the bottom sheet
                      },
                    ),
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
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (va, av) {
        context.pop(isJoined);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: appLocalizations.communityInfo,
          onBackPressed: () {
            context.pop(isJoined);
          },
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Section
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
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${widget.community.followerCount} ${appLocalizations.members}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Description Section
              Visibility(
                visible: widget.community.mythology?.isNotEmpty ?? false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizations.description,
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.community.mythology ?? '',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Manrope',
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
              // History Section
              Visibility(
                visible: widget.community.templeHistory?.isNotEmpty ?? false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizations.historyOfTemple,
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${widget.community.templeHistory}',
                      style: TextStyle(fontSize: 16, height: 1.5),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),

              // Media Section
              Text(
                appLocalizations.media,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Manrope',
                ),
              ),
              const SizedBox(height: 8),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: templeImages.length,
                // Number of images
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      context.push(
                        Routes.viewTempleImageScreen,
                        extra: TempleImageViewScreenArgs(
                          image: templeImages[index],
                          templeThumbImage:
                              widget.community.templeThumbnail?.filePath ?? '',
                          templeName: widget.community.templeName ?? '',
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage(
                            templeImages[index],
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              // Mute Notification Toggle
              BlocProvider(
                create: (context) => CommunityBloc(CommunityRepositoryImpl()),
                child: BlocConsumer<CommunityBloc, CommunityState>(
                  listener: (context, state) {
                    if (state is CommunityJoinedState) {
                      isJoined = state.isJoin;
                    } else {
                      isJoined = false;
                    }
                  },
                  builder: (context, state) {
                    return Column(
                      children: [
                        Visibility(
                          visible: isJoined,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /*CustomPaint(
                                painter: GradientBorderPainter(),
                                child: Container(
                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      border: Border(
                                        top: BorderSide.none,
                                        right: BorderSide(
                                            color: Colors.black, width: 0.5),
                                        left: BorderSide(
                                            color: Colors.black, width: 0.5),
                                        bottom: BorderSide(
                                            color: Colors.black, width: 0.2),
                                      ),
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(10))),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: 3, left: 6, bottom: 3),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text(
                                          'Mute Notification',
                                          style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        Switch(
                                          activeTrackColor:
                                              const Color(0xff8C5E26),
                                          activeColor: Colors.white,
                                          inactiveThumbColor: Colors.white,
                                          inactiveTrackColor: Color(0xff8C5E26),
                                          value: isMute,
                                          onChanged: (value) {
                                            setState(() {
                                              isMute = !isMute;
                                            });
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),*/
                              // Leave Button
                              Center(
                                child: CommonElevatedButton(
                                  bgColor: Colors.white,
                                  textColor: Colors.black,
                                  shadow: true,
                                  label: appLocalizations.leaveChannel,
                                  onPressed: () {
                                    _showLeaveBottomSheet(
                                      context,
                                      () {
                                        context.read<CommunityBloc>().add(
                                              JoinCommunityEvent(
                                                widget.community.id.toString(),
                                              ),
                                            );
                                        Navigator.pop(context);
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        Visibility(
                          visible: !isJoined,
                          child: CommonElevatedButton(
                            label: appLocalizations.join,
                            onPressed: () {
                              context.read<CommunityBloc>().add(
                                  JoinCommunityEvent(
                                      widget.community.id.toString()));
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

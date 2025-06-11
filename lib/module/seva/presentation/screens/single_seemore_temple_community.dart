import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../community_screen/data/temple_image_view_screen_args.dart';
import '../../data/single_temple_community_info_model.dart';
import '../../domain/seva_repository_impl.dart';

class SeemoreSingelTempleCommunity extends StatefulWidget {
  const SeemoreSingelTempleCommunity({super.key, required this.templeId});

  final String templeId;

  @override
  State<SeemoreSingelTempleCommunity> createState() =>
      _SeemoreSingelTempleCommunityState();
}

class _SeemoreSingelTempleCommunityState
    extends State<SeemoreSingelTempleCommunity> {
  bool isLoading = false;
  late final SevaBloc _sevaBloc;
  SingleTempleCommunityInfoModel? templeData;
  List<String> templeImages = [];
  bool isJoined = false;

  @override
  void initState() {
    super.initState();

    _sevaBloc = SevaBloc(SevaRepositoryImpl())
      ..add(
        GetSingleTempleCommunityInfoEvent(
          widget.templeId,
        ),
      );
  }

  void _getTempleImages() {
    templeImages.clear();
    if (templeData == null) return;

    templeData!.deityPhoto?.forEach((i) {
      if (i.filePath != null) templeImages.add(i.filePath!);
    });

    templeData!.interiorPhoto?.forEach((i) {
      if (i.filePath != null) templeImages.add(i.filePath!);
    });

    templeData!.exteriorPhoto?.forEach((i) {
      if (i.filePath != null) templeImages.add(i.filePath!);
    });

    templeData!.eventsPhoto?.forEach((i) {
      if (i.filePath != null) templeImages.add(i.filePath!);
    });
  }

  void _showLeaveBottomSheet(BuildContext context, VoidCallback? onLeave) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        final appLocalization = AppLocalizations.of(context)!;

        return FractionallySizedBox(
          heightFactor: 0.35,
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  width: 60.w,
                  height: 5.h,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                24.hGap,
                TextWidget(
                    textContent: appLocalization.areYouSureLeaveCommunity,
                    tStyle: style.medium16!.copyWith()),
                24.hGap,
                CommonElevatedButton(
                  label: appLocalization.leave,
                  shadow: true,
                  onPressed: onLeave,
                ),
                12.hGap,
                CommonElevatedButton(
                  label: appLocalization.cancel,
                  bgColor: Colors.white,
                  textColor: Colors.black,
                  // shadow: true,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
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
    return BlocProvider(
      create: (context) => _sevaBloc,
      child: BlocConsumer<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is SevaLoadingState) {
            setState(() {
              isLoading = true;
            });
          }
          if (state is SingleTempleCommunityInfoFetchedState) {
            setState(() {
              templeData = state.data;
              isJoined = templeData?.join ?? false;
              _getTempleImages();
              isLoading = false;
            });
          }
        },
        builder: (context, state) {
          if (isLoading) {
            return Container(
              color: Colors.white,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
          if (templeData == null) {
            return Center(
              child: TextWidget(
                  textContent: appLocalizations.noPostsFound,
                  tStyle: style.bold18!.copyWith()),
            );
          }

          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (va, av) {
              context.pop(isJoined);
            },
            child: CustomScaffold(
              appBar: CustomAppBar(
                title: appLocalizations.communityInfo,
              ),
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      Center(
                        child: CircleAvatar(
                          radius: 50,
                          backgroundImage:
                              templeData?.templeThumbnail?.filePath != null
                                  ? NetworkImage(
                                      templeData!.templeThumbnail!.filePath!)
                                  : null,
                          child: templeData?.templeThumbnail?.filePath == null
                              ? Container(
                                  color: Colors.grey[200],
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Center(
                        child: Column(
                          children: [
                            TextWidget(
                                textContent: templeData?.templeName ?? '',
                                tStyle: style.bold18!.copyWith()),
                            4.hGap,
                            TextWidget(
                                textContent:
                                    "${templeData?.followerCount ?? 0} ${appLocalizations.members}",
                                tStyle: style.bold12!.copyWith()),
                          ],
                        ),
                      ),
                      16.hGap,
                      Visibility(
                        visible: templeData?.mythology?.isNotEmpty ?? false,
                        child: _buildInfoSection(
                          title: appLocalizations.description,
                          content: templeData?.mythology ?? '',
                        ),
                      ),
                      5.hGap,
                      Visibility(
                        visible: templeData?.templeHistory?.isNotEmpty ?? false,
                        child: _buildInfoSection(
                          title: appLocalizations.historyOfTemple,
                          content: templeData?.templeHistory ?? '',
                        ),
                      ),
                      10.hGap,
                      TextWidget(
                          textContent: appLocalizations.media,
                          tStyle: style.bold16!.copyWith()),
                      10.hGap,
                      GridView.builder(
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
                                  image: templeImages[index],
                                  templeThumbImage:
                                      templeData?.templeThumbnail?.filePath ??
                                          '',
                                  templeName: templeData?.templeName ?? '',
                                  allImages: templeImages,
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
                      10.hGap,
                      BlocProvider(
                        create: (context) =>
                            CommunityBloc(CommunityRepositoryImpl()),
                        child: BlocBuilder<CommunityBloc, CommunityState>(
                          builder: (context, state) {
                            return Center(
                              child: CommonElevatedButton(
                                label: isJoined
                                    ? appLocalizations.leave
                                    : appLocalizations.join,
                                onPressed: () {
                                  if (isJoined) {
                                    _showLeaveBottomSheet(context, () {
                                      context.read<CommunityBloc>().add(
                                            JoinCommunityEvent(widget.templeId),
                                          );
                                      setState(() {
                                        isJoined = false;
                                        Navigator.pop(context);
                                      });
                                    });
                                  } else {
                                    context.read<CommunityBloc>().add(
                                          JoinCommunityEvent(widget.templeId),
                                        );
                                    setState(() {
                                      isJoined = true;
                                    });
                                  }
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoSection({required String title, required String content}) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(textContent: title, tStyle: style.bold16!.copyWith()),
        5.hGap,
        TextWidget(
          textContent:
              content.isNotEmpty ? content.replaceAll('. ', '.\n') : '',
          tStyle: style.medium14!.copyWith(color: Colors.black87),
          tAlign: TextAlign.start,
          maxLines: null,
        )
      ],
    );
  }
}

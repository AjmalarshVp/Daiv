import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/music/data/getPlayList_model.dart';
import 'package:daiv/module/media/presentation/screens/music/domain/gallery_repo_impl.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/play_songs_list.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/bloc/music_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class ListOfPlaylistScreen extends StatefulWidget {
  final PlayListArgs args;

  const ListOfPlaylistScreen({super.key, required this.args});

  @override
  State<ListOfPlaylistScreen> createState() => _ListOfPlaylistScreenState();
}

class _ListOfPlaylistScreenState extends State<ListOfPlaylistScreen> {
  late MusicBloc _bloc;
  final TextEditingController _controller = TextEditingController();
  List<PlayListData> playlist = [];
  bool isLoading = true;

  @override
  void initState() {
    _bloc = MusicBloc(repository: MusicRepositoryImpl())
      ..add(GetUserAllPlayList());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    return BlocProvider.value(
      value: _bloc,
      child: BlocListener<MusicBloc, MusicState>(
        listener: (context, state) {
          if (state is UserPlaylist) {
            isLoading = false;
            playlist = state.playList;
          }
          if (state is ShowLoadingIndicator) {
            isLoading = true;
          }
          if (state is HideLoadingIndicator) {
            isLoading = false;
          }
          if (state is MusicAddedToPlayListSuccess) {
            if (state.added) {
              CustomSnackBar(
                context: context,
                message: appLocalization.songAddedSuccessfully,
              ).showSuccess();
            } else {
              CustomSnackBar(
                context: context,
                message: appLocalization.songAlreadyexist,
              ).showWarning();
            }
          }
        },
        child: CustomScaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(
            title: appLocalization.music,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              110.hGap,
              GestureDetector(
                onTap: () {
                  _showCustomBottomSheet(context);
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: Container(
                    width: size.width,
                    height: 60,
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        border: Border(
                          top: BorderSide(color: Colors.grey, width: 0.3),
                          left: BorderSide(color: Colors.grey, width: 0.5),
                          bottom: BorderSide(color: Colors.grey, width: 1),
                          right: BorderSide(color: Colors.grey, width: 1),
                        ),
                        color: Colors.white,
                        boxShadow: []),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CustomSvgIcons(icon: SvgIcons.plusIcon),
                          10.wGap,
                          Center(
                            child: Text(
                              appLocalization.createYourPlayList,
                              style: theme
                                  .extension<TextStyleThemeExtension>()!
                                  .bold18,
                            ),
                          ),
                          const Spacer(),
                          // CustomSvgIcons(icon: SvgIcons.forwardArrow)
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              30.hGap,
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  appLocalization.myPlaylist,
                  style: theme.extension<TextStyleThemeExtension>()!.bold18,
                ),
              ),
              BlocBuilder<MusicBloc, MusicState>(
                builder: (context, state) {
                  return isLoading
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : Column(
                          children: [
                            Column(
                              children: [
                                12.hGap,
                                SizedBox(
                                  height: 420.h,
                                  child: ListView.builder(
                                      padding: EdgeInsets.zero,
                                      itemCount: playlist.length,
                                      itemBuilder: (context, index) {
                                        return GestureDetector(
                                          onTap: widget.args.songId != null
                                              ? () {
                                                  _bloc.add(AddSongToPlayList(
                                                      playListId:
                                                          playlist[index].id ??
                                                              0,
                                                      songId:
                                                          widget.args.songId ??
                                                              0));
                                                }
                                              : () {
                                                  context.push(
                                                      Routes.playListSongs,
                                                      extra: PlaySongsListArgs(
                                                          id: playlist[index]
                                                                  .id ??
                                                              0,
                                                          appBar: playlist[
                                                                      index]
                                                                  .playlistName ??
                                                              "",
                                                          songResponseList:
                                                              playlist[index]
                                                                      .songs ??
                                                                  []));
                                                },
                                          child: Padding(
                                            padding: const EdgeInsets.all(10.0),
                                            child: Container(
                                              width: 343.h,
                                              height: 67.w,
                                              // padding: EdgeInsets.symmetric(horizontal: 12.0.w, vertical: 12.0.h),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                border: Border.all(
                                                    width: 1,
                                                    color:
                                                        Colors.grey.shade300),
                                                // boxShadow: [
                                                //   BoxShadow(
                                                //     color: Colors.grey.withOpacity(0.3),
                                                //     spreadRadius: 4,
                                                //     blurRadius: 2,
                                                //     offset: const Offset(0, 4),
                                                //   ),
                                                // ],
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(10.0.w),
                                                child: Row(
                                                  children: [
                                                    (playlist[index].songs !=
                                                                null &&
                                                            playlist[index]
                                                                .songs!
                                                                .isNotEmpty &&
                                                            playlist[index]
                                                                    .songs!
                                                                    .first
                                                                    .songImage
                                                                    ?.filePath !=
                                                                null)
                                                        ? Container(
                                                            height: 51.h,
                                                            width: 51.h,
                                                            decoration:
                                                                BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(
                                                                                8),
                                                                    image:
                                                                        DecorationImage(
                                                                      image: (playlist[index].songs != null &&
                                                                              playlist[index].songs!.isNotEmpty &&
                                                                              playlist[index].songs!.first.songImage?.filePath != null)
                                                                          ? NetworkImage(
                                                                              playlist[index].songs!.first.songImage!.filePath!,
                                                                            )
                                                                          : const AssetImage(AssetsPath.music_image) as ImageProvider,
                                                                      fit: BoxFit
                                                                          .fill,
                                                                    )),
                                                          )
                                                        : Container(
                                                            height: 51.h,
                                                            width: 51.h,
                                                            child:
                                                                CustomSvgIcons(
                                                              icon: SvgIcons
                                                                  .musicIcon,
                                                              height: 30,
                                                            )),
                                                    10.wGap,
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        TextWidget(
                                                          textContent: playlist[
                                                                      index]
                                                                  .playlistName ??
                                                              "",
                                                          tStyle: theme
                                                              .extension<
                                                                  TextStyleThemeExtension>()!
                                                              .bold14!,
                                                        ),
                                                        TextWidget(
                                                          textContent:
                                                              appLocalization
                                                                  .songs,
                                                          tStyle: theme
                                                              .extension<
                                                                  TextStyleThemeExtension>()!
                                                              .regular12!,
                                                        ),
                                                      ],
                                                    ),
                                                    const Spacer(),
                                                    10.wGap
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      }),
                                ),
                              ],
                            )
                          ],
                        );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  void _showCustomBottomSheet(BuildContext ctx) {
    final appLocalizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    showModalBottomSheet(
      backgroundColor: theme.cardColor,
      elevation: 0,
      context: ctx,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: CustomBottomSheetContent(
            height: 250.h,
            widget: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    textContent: appLocalizations.giveYourPlaylistName,
                    tStyle: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),
                  ),
                  Container(
                    height: 60.h,
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(),
                    ),
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      CommonElevatedButton(
                        width: 160.w,
                        // isBorderEnable: true,
                        label: appLocalizations.cancel,
                        labelTStyle: TextStyle(color: Colors.black),
                        color: Colors.white,
                        bgColor: Colors.white,
                        textColor: Colors.black,
                        shadow: true,
                        onPressed: () {
                          context.pop();
                        },
                      ),
                      10.wGap,
                      CommonElevatedButton(
                        width: 160.w,
                        shadow: true,
                        label: appLocalizations.create,
                        onPressed: () {
                          if (_controller.text.isNotEmpty) {
                            _bloc.add(CreatePlaylist(name: _controller.text));
                          }
                          context.pop();
                        },
                        labelTStyle:
                            const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

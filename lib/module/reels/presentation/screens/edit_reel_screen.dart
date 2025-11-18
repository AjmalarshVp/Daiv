import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
import 'package:daiv/module/reels/presentation/screens/arguments/edit_reel_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_progress_dialog.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_field.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

class EditReelScreen extends StatefulWidget {
  const EditReelScreen({
    super.key,
    required this.args,
  });

  final EditReelScreenArgs args;

  @override
  State<EditReelScreen> createState() => _EditReelScreenState();
}

class _EditReelScreenState extends State<EditReelScreen> {
  Offset dragPosition = const Offset(50, 100);
  bool isOnSpeaker = true;

  late ReelBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = ReelBloc(reelApi: ReelApiImpl());
    widget.args.videoPlayerController.play();
    widget.args.videoPlayerController.setLooping(true);
  }

  @override
  void dispose() {
    super.dispose();
    widget.args.videoPlayerController.dispose();
  }

  void _switchVolume() async {
    setState(() {
      if (widget.args.videoPlayerController.value.volume <= 0) {
        widget.args.videoPlayerController
            .setVolume(1)
            .then((v) => isOnSpeaker = true);
      } else {
        widget.args.videoPlayerController
            .setVolume(0)
            .then((v) => isOnSpeaker = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      appBar: CustomAppBar(
        backGroundColor: Colors.white,
        title: '',
        action: [
          // GestureDetector(
          //   onTap: _switchVolume,
          //   child: CustomSvgIcons(
          //     icon: isOnSpeaker ? SvgIcons.speakerIcon : SvgIcons.muteIcon,
          //   ),
          // ),
          // 10.wGap,
        ],
      ),
      backgroundColor: Colors.white,
      body: BlocProvider(
        create: (_) => _bloc,
        child: BlocListener<ReelBloc, ReelState>(
          listener: (context, state) {
            if (state is Uploading) {
              CustomProgressDialog.show(context, "Uploading...");
            }
            if (state is ReelAdded) {

              context.pop();
              // Trigger additional actions
              CustomSnackBar(context: context, message: 'Uploaded Successfully!',)
                  .showSuccess();
              context.pop();
              context.pop();
              BlocProvider.of<ReelBloc>(widget.args.reelBlocCtx)
                  .add(GetMyReels(isMyProfile: true));

              // ScaffoldMessenger.of(context).showSnackBar(
              //   SnackBar(
              //     backgroundColor: Colors.white,
              //     content: Container(
              //       height: 70,
              //       padding: const EdgeInsets.all(10),
              //       decoration: const BoxDecoration(
              //         color: Colors.white,
              //         borderRadius: BorderRadius.only(
              //           topLeft: Radius.circular(12),
              //           topRight: Radius.circular(12),
              //         ),
              //       ),
              //       child: Row(
              //         mainAxisAlignment: MainAxisAlignment.center,
              //         children: [
              //           CustomSvgIcons(
              //             width: 24.0,
              //             height: 24.0,
              //             icon: SvgIcons.checkicon,
              //           ),
              //           const SizedBox(width: 10),
              //           const Text(
              //             'Uploaded Successfully!',
              //             style: TextStyle(
              //               fontSize: 20.0,
              //               color: Colors.black,
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //     duration: const Duration(seconds: 2),
              //   ),
              // );





              // if(context.canPop()){
              //   context.pop();
              // }
            }

            if (state is Error) {
              CustomProgressDialog.dismiss(context);
              context.pop();
              CustomSnackBar(context: context, message: state.errorMessage)
                  .showError();
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                Expanded(child: buildReelEditWidget(style)),
                20.hGap,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: theme.disabledColor,
                          ),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(17),
                        child: CustomSvgIcons(icon: SvgIcons.refreshIcon),
                      ),
                    ),
                    // GestureDetector(
                    //   onTap: () =>
                    //       _openBottomSheetForMusic(context, theme, style, size),
                    //   child: Container(
                    //     decoration: BoxDecoration(
                    //       border: Border.all(
                    //         color: theme.disabledColor,
                    //       ),
                    //       color: const Color(0xFFF3F1EB),
                    //       shape: BoxShape.circle,
                    //     ),
                    //     padding: const EdgeInsets.all(24),
                    //     child: CustomSvgIcons(
                    //       icon: SvgIcons.musicOutlinedIcon,
                    //       height: 30,
                    //     ),
                    //   ),
                    // ),
                    GestureDetector(
                      onTap: () {
                        _openBottomSheetForUpload(context, theme, style, size);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: theme.disabledColor,
                          ),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(14),
                        child: const Icon(CupertinoIcons.forward),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildReelEditWidget(TextStyleThemeExtension style) {
    return Stack(
      children: [
        Container(
          height: double.maxFinite,
          width: double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.redAccent,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: FittedBox(
              fit: BoxFit.fill,
              child: SizedBox(
                width: 1,
                height: 1,
                child: VideoPlayer(
                  widget.args.videoPlayerController,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: dragPosition.dy,
          left: dragPosition.dx,
          child: GestureDetector(
            onPanUpdate: (details) {
              setState(() {
                dragPosition += details.delta; // Move DragTarget
              });
            },
            child: const Row(
              children: [
                // ClipRRect(
                //   borderRadius: BorderRadius.circular(8),
                //   child: Image.asset(
                //     AssetsPath.aartiIcon,
                //     width: 35,
                //     height: 35,
                //     fit: BoxFit.cover,
                //   ),
                // ),
                // 10.wGap,
                // Text(
                //   'Om Jai Jagadhish',
                //   style: style.bold14?.copyWith(
                //     color: Colors.white,
                //   ),
                // ),
                // 10.wGap,
                // CustomSvgIcons(
                //   icon: SvgIcons.musicOutlinedIcon,
                //   color: Colors.white,
                // ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _openBottomSheetForMusic(
    BuildContext context,
    ThemeData theme,
    TextStyleThemeExtension style,
    Size size,
  ) {
    final searchController = TextEditingController();
    showModalBottomSheet(
      context: context,
      builder: (ctx) => CustomBottomSheetContent(
        height: size.height / 1.8,
        innerPadding: const EdgeInsets.all(8),
        outerPadding: const EdgeInsets.all(8),
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Choose Aarti Song',
                  style: style.bold14,
                ),
                GestureDetector(
                  onTap: () {
                    context.pop();
                  },
                  child: const Icon(
                    Icons.close,
                    size: 32,
                  ),
                )
              ],
            ),
            7.hGap,
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade400,
                          blurRadius: 3,
                          spreadRadius: 1,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: TextFormField(
                      controller: searchController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: 'Search',
                        hintStyle: style.regular14lightGrey,
                        prefixIcon: const Icon(
                          CupertinoIcons.search,
                          color: Colors.grey,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            10.hGap,
            Text('Recent', style: style.bold14),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                const Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                const Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                const Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
            15.hGap,
            Text('Trending', style: style.bold14),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                const Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                const Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
            5.hGap,
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AssetsPath.aartiIcon,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                  ),
                ),
                10.wGap,
                const Text('Om Jai Jagadhish'),
                const Spacer(),
                CustomSvgIcons(
                  icon: SvgIcons.playIcon,
                  color: Colors.black,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _openBottomSheetForUpload(
    BuildContext context,
    ThemeData theme,
    TextStyleThemeExtension style,
    Size size,
  ) {
    final captionController = TextEditingController();
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      clipBehavior: Clip.none,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 30,
          left: 10,
          right: 10,
          top: 10,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('New Reel', style: style.bold14),
                    GestureDetector(
                        onTap: () {
                          context.pop();
                        },
                        child: const Icon(Icons.close)),
                  ],
                ),
              ),
              Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 55, vertical: 10),
                width: double.maxFinite,
                height: size.height * 0.5,
                child: buildReelEditWidget(style),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Form(
                        key: _formKey,
                        child: CustomTextFormField(
                          textEditingController: captionController,
                          hintText: 'Write a Caption',
                          validator: (value) =>
                              (value ?? '').isEmpty ? "Write a caption" : null,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              7.hGap,
              CommonElevatedButton(
                label: 'Upload',
                shadow: true,
                onPressed: () {

                  if (_formKey.currentState!.validate()) {
                    _bloc.add(AddReel(
                        description: captionController.text,
                        reelsVideo: widget.args.recordedFile,
                        duration: widget.args.videoPlayerController.value
                            .duration.inSeconds));
                    context.pop();
                  }
                },
              ),
              7.hGap,
            ],
          ),
        ),
      ),
    );
  }
}

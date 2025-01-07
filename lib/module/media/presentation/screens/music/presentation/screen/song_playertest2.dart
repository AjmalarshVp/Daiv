// import 'package:daiv/common_import.dart';
// import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
// import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
// import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/player_widget.dart';
// import 'package:daiv/utils/audio_common_service.dart';
// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
// import 'package:daiv/utils/constants/assets_path.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
//
// import '../../../../../../../utils/constants/routes_name.dart';
// import '../bloc/music_bloc.dart';
//
// class SongPlayer extends StatefulWidget {
//   const SongPlayer({super.key, required this.songs});
//
//   final SongPLayerArguments songs;
//
//   @override
//   State<SongPlayer> createState() => _SongPlayerState();
// }
//
// class _SongPlayerState extends State<SongPlayer> with SingleTickerProviderStateMixin {
//   final AudioPlayerService _service = AudioPlayerService();
//   final ValueNotifier<bool> isPlaying = ValueNotifier<bool>(false);
//   late ValueNotifier<int> index;
//   late AnimationController _controller;
//
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(seconds: 3),
//       vsync: this,
//     );
//
//     _controller.repeat();
//
//     index = ValueNotifier<int>(widget.songs.index ?? 0);
//
//     List<String> songUrls = [];
//     for (var song in widget.songs.songs) {
//       songUrls.add(song.songAudio?.filePath ?? "");
//     }
//
//     _service
//         .playAudio(AudioArguments(songsUrl: songUrls, index: 0))
//         .then((val) {
//       // Update the state that the song is playing
//       isPlaying.value = true;
//
//       // Print the favourite status after the async operation
//       print("Favourite status: ${widget.songs.songs[index.value].favourite}");
//     }).catchError((error) {
//       // Handle error if any while playing audio
//       print("Error playing audio: $error");
//     });
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     _service.stopAudio();
//     super.dispose();
//   }
//
//   String formatDuration(Duration d) {
//     String twoDigits(int n) => n.toString().padLeft(2, '0');
//     String minutes = twoDigits(d.inMinutes.remainder(60));
//     String seconds = twoDigits(d.inSeconds.remainder(60));
//     return "$minutes:$seconds";
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     final musicBloc = context.read<MusicBloc>();
//
//     final theme = Theme.of(context);
//     final style = theme.extension<TextStyleThemeExtension>()!;
//     final size = MediaQuery.of(context).size;
//     return CustomScaffold(
//       appBar: CustomAppBar(
//         title: "Now Playing",
//         action: [
//           CustomSvgIcons(
//             icon: SvgIcons.searchIcon,
//           ),
//           const SizedBox(width: 25), // Gap between icons
//           CustomSvgIcons(icon: SvgIcons.notificationIcon),
//           const SizedBox(width: 25), // Gap between icons
//           CustomSvgIcons(
//             icon: widget.songs.songs[index.value].favourite
//                 ? SvgIcons.favFilledIcon
//                 : SvgIcons.heart,
//             onTap: () {
//               context.push(Routes.savedItemsScreen);
//
//             },
//           ),
//           const SizedBox(width: 15), // Gap between icons
//         ],
//       ),
//       body: Container(
//         height: MediaQuery.of(context).size.height,
//         width: MediaQuery.of(context).size.width,
//         decoration: const BoxDecoration(
//             image: DecorationImage(
//                 image: AssetImage(AssetsPath.bg), fit: BoxFit.cover)),
//         child: ValueListenableBuilder(
//             valueListenable: index,
//             builder: (context, val, _) {
//               return Padding(
//                 padding: const EdgeInsets.
//
//
//                 only(top: 100),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       "Song ID: ${widget.songs.songs[index.value].id ?? "Unknown"}",
//                       style: TextStyle(
//                           fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
//                       textAlign: TextAlign.center,
//                     ),
//                     Container(
//                       height: size.height * 0.5,
//                       width: size.width * 0.9,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.black,
//                         boxShadow: const [
//                           BoxShadow(
//                             color: Color(0xffF2CF66),
//                             blurRadius: 10,
//                             spreadRadius: 5,
//                             offset: Offset(0, 10), // Move the shadow down (positive y-offset)
//                           ),
//                         ],
//                         image: DecorationImage(
//                           image: NetworkImage(
//                             widget.songs.songs[index.value].songImage
//                                 ?.filePath ?? "",
//                           ),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(
//                           top: 0, bottom: 30, left: 0, right: 0),
//                       child: Container(
//                         decoration: BoxDecoration(
//                             borderRadius: const BorderRadius.only(
//                                 topRight: Radius.circular(12),
//                                 topLeft: Radius.circular(12)),
//                             color: Colors.white,
//                             boxShadow: [
//                               BoxShadow(
//                                 color:
//                                 const Color(0xFF000000).withOpacity(0.14),
//                                 blurRadius: 3,
//                                 spreadRadius: 1,
//                                 offset: const Offset(10, 0),
//                               ),
//                             ]),
//                         child: Padding(
//                           padding: const EdgeInsets.all(20),
//                           child: Column(
//                             children: [
//                               Row(
//                                 mainAxisAlignment:
//                                 MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Column(
//                                     crossAxisAlignment:
//                                     CrossAxisAlignment.start,
//                                     children: [
//                                       TextWidget(
//                                         textContent: widget.songs
//                                             .songs[index.value].songName ?? "",
//                                         tStyle: style.medium20!,
//                                       ),
//                                       TextWidget(
//                                         textContent: widget
//                                             .songs
//                                             .songs[index.value]
//                                             .singerName ?? "",
//                                         tStyle: style.regular14lightGrey!
//                                             .copyWith(fontSize: 16),
//                                       ),
//                                     ],
//                                   ),
//                                   CustomSvgIcons(
//                                     height: 15.h,
//                                     icon: SvgIcons.horizontalThreeDots,
//                                     onTap: () {},
//                                   ),
//                                 ],
//                               ),
//                               // Controls below for shuffle, previous, play/pause, forward, repeat
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             }),
//       ),
//     );
//   }
// }

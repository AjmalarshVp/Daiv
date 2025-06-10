import 'package:daiv/module/media/presentation/screens/music/data/song_model.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/song_player_argumets.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class DailyMixWidget extends StatefulWidget {
  final List<SongResponseList> mixes;

  const DailyMixWidget({super.key, required this.mixes});

  @override
  State<DailyMixWidget> createState() => _DailyMixWidgetState();
}

class _DailyMixWidgetState extends State<DailyMixWidget> {
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            context.push(Routes.musicListPage,
                extra: MusicListArgs(appBarName: appLocalizations.dailyMix, songs: []));
          },
          child: CommonSeeMoreListTile(
            txt:  appLocalizations.dailyDevotion,
            isSeeMore: false,
            onTap: () {},
          ),
        ),
        const SizedBox(height: 12),
        Column(
            children: List.generate(widget.mixes.length, (index) {
          return _buildMixContainer(widget.mixes[index], index);
        })),
      ],
    );
  }

  Widget _buildMixContainer(SongResponseList mix, int index) {
    return GestureDetector(
      onTap: () {
        context.push(Routes.songPlayerScreen,
            extra: SongPLayerArguments(index: index, songs: widget.mixes));
      },
      child: Card(
        elevation: 2,
        // color: Colors.transparent,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            // color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(width: 1,color: Colors.white),
            // boxShadow: [
            //   BoxShadow(
            //     color: Colors.grey.withOpacity(0.1),
            //     spreadRadius: 1,
            //     blurRadius: 2,
            //     offset: const Offset(0, 4),
            //   ),
            // ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0), // Adjust the radius as needed
                child: Image.network(
                  mix.songImage?.filePath ?? "",
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, _, __) {
                    return const SizedBox(
                      width: 40,
                      height: 40,
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mix.songName ?? "",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    mix.singerName ?? "",
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

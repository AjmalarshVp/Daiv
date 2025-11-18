import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/module/media/presentation/screens/music/presentation/widgets/music_list.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';

class MusicListScreen extends StatefulWidget {
  final MusicListArgs args;

  const MusicListScreen({super.key, required this.args});

  @override
  State<MusicListScreen> createState() => _MusicListScreenState();
}

class _MusicListScreenState extends State<MusicListScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.appBarName,
        titleStyle: style.bold18?.copyWith(
          fontFamily: "CabinetGrotesk",
          fontWeight: FontWeight.w500,
        ),
        backGroundColor: Colors.white,
      ),
      body: widget.args.songs.isNotEmpty?MusicList(
        categoryName: "",
        musicData: widget.args.songs,
        showArtistName: widget.args.showArtistName,
      ): Center(
        child: TextWidget(textContent: "No Music Avaliable",
        tStyle: style.regular16!.copyWith(color: Colors.black)),
      ),
    );
  }
}

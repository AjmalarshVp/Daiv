import 'package:daiv/module/media/presentation/screens/music/presentation/arguments/music_list_args.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../seva/presentation/widgets/seva_category_widget.dart';
import '../../data/arati_model.dart';

class PopularAratiWidget extends StatefulWidget {
  final List<PopularAratiModel> aratiList;

  const PopularAratiWidget({Key? key, required this.aratiList})
      : super(key: key);

  @override
  State<PopularAratiWidget> createState() => _PopularAratiWidgetState();
}

class _PopularAratiWidgetState extends State<PopularAratiWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              context.push(Routes.musicListPage,
                  extra: MusicListArgs(appBarName: "Popular Arati"));
            },
            child:  CommonSeeMoreListTile(
              txt: "Popular Arati",
              isSeeMore: false, onTap: () {  },
            ),
          ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [

          // Row(
          //   children: [
          //     Image.asset(
          //       "assets/png/Group 3.png",
          //       width: 20,
          //       height: 20,
          //       fit: BoxFit.cover,
          //     ),
          //     const SizedBox(width: 12),
          //     const Text(
          //       "Popular Arati",
          //       style: TextStyle(
          //         fontSize: 18,
          //         fontWeight: FontWeight.bold,
          //         color: Colors.black87,
          //       ),
          //     ),
          //   ],
          // ),
          // const Text(
          //       "Show More",
          //       style: TextStyle(
          //         fontSize: 14,
          //         color: Colors.brown,
          //         decoration: TextDecoration.underline,
          //       ),
          //     ),
          //   ],
          // ),
          const SizedBox(height: 12),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.aratiList.length,
              itemBuilder: (context, index) {
                return _buildAratiContainer(widget.aratiList[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAratiContainer(PopularAratiModel arati) {
    return Container(
      margin: const EdgeInsets.only(right: 12.0),
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(
          image: AssetImage(arati.imagePath),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 8,
            left: 8,
            child: Text(
              arati.aratiName,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

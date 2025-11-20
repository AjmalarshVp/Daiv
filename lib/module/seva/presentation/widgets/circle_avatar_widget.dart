import 'package:daiv/common_import.dart';
import 'package:daiv/module/seva/data/models/all_deity_model.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:go_router/go_router.dart';

class SevaTempModel {
  final String name;
  final String image;

  SevaTempModel({required this.name, required this.image});
}

class SevaCircleAvatarWidget extends StatelessWidget {
  const SevaCircleAvatarWidget({
    super.key,
    required this.allDeitiesList,
  });

  final List<Content> allDeitiesList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemCount: allDeitiesList.length > 4 ? 4 : allDeitiesList.length,
      itemBuilder: (context, index) => GestureDetector(
        onTap: () {
          context.push(
            Routes.exploreTempleDietyStateScreen,
            extra: allDeitiesList[index].dietyName,
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              CircleAvatar(
                radius: 35,
                backgroundImage: NetworkImage(
                  allDeitiesList[index].dietyUrl ?? '',
                ),
              ),
              Text(
                allDeitiesList[index].dietyName ?? '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

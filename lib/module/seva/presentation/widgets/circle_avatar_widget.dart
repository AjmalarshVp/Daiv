import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';

class SevaTempModel {
  final String name;
  final String image;

  SevaTempModel({required this.name, required this.image});
}

class SevaCircleAvatarWidget extends StatelessWidget {
  SevaCircleAvatarWidget({super.key});

  final List<SevaTempModel> deityList = [
    SevaTempModel(
      name: 'Saraswati',
      image:
          'https://i.pinimg.com/originals/db/f6/00/dbf600c23c1b9e8d1e30f37e3e3df5cc.jpg',
    ),
    SevaTempModel(
      name: 'Shiva',
      image: 'https://wallpaperaccess.com/full/4838676.jpg',
    ),
    SevaTempModel(
      name: 'Vishnu',
      image: 'https://avatarfiles.alphacoders.com/802/80236.png',
    ),
    SevaTempModel(
      name: 'Durga',
      image:
          'https://1.bp.blogspot.com/-dL5GRNzssKo/YUcAU3rV6kI/AAAAAAAAEMY/XIxTPG0fTz4jpySVrSnC_HBuP0OuAxDXwCLcBGAsYHQ/s1294/Durga-Maa-Image.jpg',
    ),
    SevaTempModel(
      name: 'Parvathi',
      image:
          'https://i0.wp.com/glorioushinduism.com/wp-content/uploads/2017/04/parvati.jpg?resize=594%2C400&ssl=1',
    ),
    SevaTempModel(
      name: 'Ganesh',
      image:
          'https://i.pinimg.com/originals/e9/2c/bb/e92cbb042e7453cecfc30495e5d4ce45.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemCount: deityList.length > 4 ? 4 : deityList.length,
      itemBuilder: (context, index) => GestureDetector(
        onTap: () {
          CustomSnackBar(
            context: context,
            message: 'Not available',
          ).showWarning();
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              CircleAvatar(
                radius: 35,
                backgroundImage: NetworkImage(deityList[index].image),
              ),
              Text(deityList[index].name)
            ],
          ),
        ),
      ),
    );
  }
}

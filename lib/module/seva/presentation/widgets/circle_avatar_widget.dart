import 'package:daiv/common_import.dart';
import 'package:daiv/module/seva/data/seva_module.dart';

class SevaCircleAvatarWidget extends StatelessWidget {
  SevaCircleAvatarWidget({super.key});

  final List<Seva> deityList = [
    Seva(name: 'Saraswati', image: 'assets/png/saraswati.png'),
    Seva(name: 'Shiva', image: 'assets/png/shivaa.png'),
    Seva(name: 'Vishnu', image: 'assets/png/vishnu.png'),
    Seva(name: 'Durga', image: 'assets/png/durga.png'),
    Seva(name: 'Parvathi', image: 'assets/png/parvati.png'),
    Seva(name: 'Ganesh', image: 'assets/png/ganesh.png'),
    Seva(name: 'Krishna', image: 'assets/png/krishna.png'),
    Seva(name: 'Hanuman', image: 'assets/png/hanuman.png'),
    Seva(name: 'Ram', image: 'assets/png/ram.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 35,
              backgroundImage: AssetImage(deityList[index].image),
            ),
            Text(deityList[index].name)
          ],
        ),
      ),
    );
  }
}

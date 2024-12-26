import 'package:daiv/module/favourites/presentation/widgets/temple_showmore_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';

import '../../../../common_import.dart';
import '../../data/temple_model.dart';


class TempleSeemoreScreen extends StatefulWidget {
  const TempleSeemoreScreen({super.key});

  @override
  State<TempleSeemoreScreen> createState() => _TempleSeemoreScreenState();
}

class _TempleSeemoreScreenState extends State<TempleSeemoreScreen> {

  final List<TempleItem> temples = [
    TempleItem(
      location: 'Varanasi',
      imageUrl: 'assets/png/shri_ram_mandir.png',
      templeName: 'Shri Ram Mandir',
      deityName: 'Lord Ram',
      rating: 4.8,
    ),
    TempleItem(
      location: 'Thanjavur',
      imageUrl: 'assets/png/brahadeshwara_temple.png',
      templeName: 'Brahadeshwara Temple',
      deityName: 'Lord Shiva',
      rating: 4.7,
    ),
    TempleItem(
      location: 'Madurai',
      imageUrl: 'assets/png/meenakshi_amman_temple.png',
      templeName: 'Meenakshi Amman Temple',
      deityName: 'Goddess Meenakshi',
      rating: 4.7,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Videos'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
               TempleShowmoreWidget(templeItem: temples)
              ],
            ),

          )
        ],
      ),
    );
  }
}

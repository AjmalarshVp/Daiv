import 'package:daiv/module/seva/data/seva_model.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/data/seva_module.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';

class DeityListScreen extends StatefulWidget {
  const DeityListScreen({super.key});

  @override
  DeityListScreenState createState() => DeityListScreenState();
}

class DeityListScreenState extends State<DeityListScreen> {
  List<Content> filteredDeityList = [
    Content(
      itemId: 0,
      itemName: 'Saraswathi',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://i.pinimg.com/originals/db/f6/00/dbf600c23c1b9e8d1e30f37e3e3df5cc.jpg',
      itemType: '',
    ),
    Content(
      itemId: 1,
      itemName: 'Shiva',
      description: '',
      price: 0,
      thumbnailUrl: 'https://wallpaperaccess.com/full/4838676.jpg',
      itemType: '',
    ),
    Content(
      itemId: 2,
      itemName: 'Vishnu',
      description: '',
      price: 0,
      thumbnailUrl: 'https://avatarfiles.alphacoders.com/802/80236.png',
      itemType: '',
    ),
    Content(
      itemId: 3,
      itemName: 'Durga',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://1.bp.blogspot.com/-dL5GRNzssKo/YUcAU3rV6kI/AAAAAAAAEMY/XIxTPG0fTz4jpySVrSnC_HBuP0OuAxDXwCLcBGAsYHQ/s1294/Durga-Maa-Image.jpg',
      itemType: '',
    ),
    Content(
      itemId: 4,
      itemName: 'Parvathi',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://i0.wp.com/glorioushinduism.com/wp-content/uploads/2017/04/parvati.jpg?resize=594%2C400&ssl=1',
      itemType: '',
    ),
    Content(
      itemId: 5,
      itemName: 'Ganesh',
      description: '',
      price: 0,
      thumbnailUrl:
          'https://i.pinimg.com/originals/e9/2c/bb/e92cbb042e7453cecfc30495e5d4ce45.jpg',
      itemType: '',
    ),
  ];
  TextEditingController searchController = TextEditingController();
  String selectedId = '';

  @override
  void initState() {
    super.initState();
    searchController.addListener(_filterDeities);
  }

  void _filterDeities() {
    String query = searchController.text.toLowerCase();
  }

  @override
  void dispose() {
    searchController.removeListener(_filterDeities);
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Select Deity',
      ),
      body: Column(
        children: [
          SearchWidget(
            searchController: searchController,
            onSearch: (query) {
              _filterDeities();
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredDeityList.length,
              itemBuilder: (context, index) {
                final item = filteredDeityList[index];
                return Container(
                  margin:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          item.thumbnailUrl ?? '',
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) {
                            return const Center(
                                child: CircularProgressIndicator());
                          },
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          item.itemName ?? '',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF363B4B),
                          ),
                        ),
                      ),
                      Radio<String>(
                        value: item.itemId.toString(),
                        groupValue: selectedId,
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              selectedId = value;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CommonElevatedButton(label: 'Apply', isDisable: true),
          ),
        ],
      ),
    );
  }
}

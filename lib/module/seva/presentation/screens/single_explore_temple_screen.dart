import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_details_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_widgets.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_field.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class SingleExploreTempleScreen extends StatefulWidget {
  const SingleExploreTempleScreen({super.key, required this.temple});
  final Content temple;

  @override
  State<SingleExploreTempleScreen> createState() =>
      _SingleExploreTempleScreenState();
}

class _SingleExploreTempleScreenState extends State<SingleExploreTempleScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(title: widget.temple.templeName ?? ''),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              TempleImage(
                templeImages: [widget.temple.templeThumbnailUrl ?? ''],
              ),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            widget.temple.templeName ?? '',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 10),
                        CustomButton(
                          label: 'Join',
                          textColor: Colors.black,
                          bgColor: Colors.white,
                          onPressed: () {},
                        )
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.temple.mainDeityName ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      widget.temple.address ?? '',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    // GestureDetector(
                    //   onTap: () {
                    //     // context.push(Routes.sevaSeeMoreScreen);
                    //   },
                    //   child: const Align(
                    //     alignment: Alignment.centerRight,
                    //     child: Text(
                    //       'Show More',
                    //       style: TextStyle(
                    //         fontSize: 14,
                    //         color: Color(0xFF8C5E26),
                    //         decoration: TextDecoration.underline,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ..._buildRatingStars(widget.temple.rating!.toDouble()),
                        const SizedBox(width: 8),
                        Text(
                          '${widget.temple.rating}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          formatReviewCount(0),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: CustomSvgIcons(
                            icon: SvgIcons.shareIcon,
                            height: 15,
                            width: 15,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const DonationList(),
              const PrasadhamScreen(),
              const SevaScreen(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Divider(
            color: Theme.of(context).disabledColor,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 70,
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CommonElevatedButton(
                    label: 'Proceed',
                    // isDisable: selectedSevaList.isEmpty,
                    bgColor: null,
                    onPressed: () {
                      // context.push(
                      //   Routes.newDetailsScreen,
                      //   extra: NewDetailsScreenArgs(
                      //     temple: widget.sevaArgs.temple,
                      //     itemType: widget.sevaArgs.itemType,
                      //     itemId: widget.sevaArgs.itemId,
                      //     totalAmount: totalAmount,
                      //     selectedDate: _selectedDate,
                      //     selectedSevas: selectedSevaList,
                      //   ),
                      // );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String formatReviewCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k Reviews';
    } else {
      return '$count Reviews';
    }
  }

  List<Widget> _buildRatingStars(double rating) {
    List<Widget> stars = [];
    int fullStars = rating.toInt();
    double partialStar = rating - fullStars;

    for (int i = 0; i < fullStars; i++) {
      stars.add(const Icon(Icons.star, color: Colors.amber, size: 20));
    }

    if (partialStar > 0) {
      stars.add(const Icon(Icons.star_half, color: Colors.amber, size: 20));
    }

    for (int i = fullStars + (partialStar > 0 ? 1 : 0); i < 5; i++) {
      stars.add(const Icon(Icons.star_border, color: Colors.amber, size: 20));
    }

    return stars;
  }
}

class DonationList extends StatelessWidget {
  const DonationList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ExpansionTile(
          title: const Text(
            'Donation',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF8D8E9F),
              fontWeight: FontWeight.w600,
            ),
          ),
          children: [
            const DonationItem(
              imageUrl:
                  'https://static.sadhguru.org/d/46272/1653300374-annadhanam-1000x600.jpg',
              title: 'Anna Danam',
              description: 'Minimum Amount - ₹800',
            ),
            10.hGap,
            const DonationItem(
              imageUrl:
                  'https://www.pillaicenter.com/specials/wp-content/uploads/2023/05/Individual-Vastra-Dhanam400.jpg',
              title: 'Vastra Danam',
              description: 'Minimum Amount - ₹800',
            ),
            10.hGap,
            const DonationItem(
              imageUrl:
                  'https://repository.education.gov.in/wp-content/uploads/bfi_thumb/ie-1-o7efl4akagds809as1la7z2u7o2x3py6j3j8dak1nc.jpg',
              title: 'Education Danam',
              description: 'Minimum Amount - ₹800',
            ),
          ],
        ),
      ),
    );
  }
}

class DonationItem extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String description;

  const DonationItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
  });

  @override
  State<DonationItem> createState() => _DonationItemState();
}

class _DonationItemState extends State<DonationItem> {
  bool isTextFieldVisible = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  widget.imageUrl,
                  height: 35,
                  width: 35,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.3,
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              30.wGap,
              GestureDetector(
                onTap: () {
                  setState(() {
                    isTextFieldVisible = !isTextFieldVisible;
                  });
                },
                child: GradientBorderContainer(
                  height: 32,
                  width: 120,
                  gradientColors: const [
                    Color(0xFFFFEAAE),
                    Color(0xFFCD9738),
                  ],
                  borderRadius: 8,
                  padding: EdgeInsets.zero,
                  child: Text(isTextFieldVisible ? 'Remove' : 'Add'),
                ),
              ),
            ],
          ),
          const Text(
            'Minimum amount - ₹800',
            style: TextStyle(
              color: Color(0xFF67687C),
            ),
          ),
          Visibility(
            visible: isTextFieldVisible,
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 60.h,
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Theme.of(context).disabledColor,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Theme.of(context).disabledColor,
                          ),
                        ),
                        hintText: 'Amount',
                        suffix: GestureDetector(
                          onTap: () {},
                          child: GradientBorderContainer(
                            height: 32,
                            width: 120,
                            gradientColors: const [
                              Color(0xFFFFEAAE),
                              Color(0xFFCD9738),
                            ],
                            borderRadius: 8,
                            padding: EdgeInsets.zero,
                            child: Text('Donate'),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PrasadhamScreen extends StatelessWidget {
  const PrasadhamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ExpansionTile(
          title: const Text(
            'Prasadham',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF8D8E9F),
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Delivery Section
                  Text(
                    'Check delivery',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                  10.hGap,
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextFormField(
                          textEditingController: TextEditingController(),
                          hintText: 'Enter pincode',
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          // Handle check pincode logic
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Check',
                          style: TextStyle(
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      CustomSvgIcons(
                        icon: SvgIcons.box,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Expected delivery in 7–8 days',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Product List
                  ProductItem(
                    imageUrl:
                        'https://www.ruchikrandhap.com/wp-content/uploads/2020/09/Coconut-Laddoos_1-1.jpg',
                    title: 'Ladoo',
                    description:
                        'The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too.',
                    price: '₹1,600',
                    weight: '500 grams',
                  ),
                  ProductItem(
                    imageUrl:
                        'https://www.relishthebite.com/wp-content/uploads/2015/01/CurdRice-3.jpg',
                    title: 'Curd Rice',
                    description:
                        'The Meenakshi Temple complex is literally a city – one of the largest...',
                    price: '₹800',
                    weight: '500 grams',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductItem extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String description;
  final String price;
  final String weight;

  const ProductItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.price,
    required this.weight,
  });

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  int quantity = 1;
  bool isAdded = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              widget.imageUrl,
              height: 70,
              width: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 10),
                GradientBorderContainer(
                  height: 32,
                  width: 120,
                  gradientColors: const [
                    Color(0xFFFFEAAE),
                    Color(0xFFCD9738),
                  ],
                  borderRadius: 12,
                  padding: EdgeInsets.zero,
                  child: Text('500 grams'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            children: [
              Text(
                widget.price,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              if (isAdded)
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (quantity > 1) {
                          setState(() {
                            quantity--;
                          });
                        } else {
                          setState(() {
                            isAdded = false;
                          });
                        }
                      },
                      icon: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).disabledColor,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.all(3),
                        child: const Icon(Icons.remove),
                      ),
                    ),
                    Text(
                      quantity.toString().padLeft(2, '0'),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          quantity++;
                          if (quantity > 1) {
                            isAdded = true;
                          }
                        });
                      },
                      icon: const GradientBorderContainer(
                        borderRadius: 8,
                        gradientColors: [
                          Color(0xFFFFEAAE),
                          Color(0xFFCD9738),
                        ],
                        padding: EdgeInsets.all(3),
                        child: Icon(Icons.add),
                      ),
                    ),
                  ],
                )
              else
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isAdded = true;
                    });
                  },
                  child: GradientBorderContainer(
                    borderRadius: 8,
                    width: 117,
                    height: 32,
                    gradientColors: [
                      Color(0xFFFFEAAE),
                      Color(0xFFCD9738),
                    ],
                    padding: EdgeInsets.all(3),
                    child: Text('Add'),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class SevaScreen extends StatelessWidget {
  const SevaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ExpansionTile(
          title: const Text(
            'Seva',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF8D8E9F)),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Seva List
                  SevaItem(
                    imageUrl:
                        'https://i.ytimg.com/vi/GKXTBHAwTt8/maxresdefault.jpg',
                    title: 'Bhajan Seva',
                    description:
                        'The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too.',
                    price: '₹800',
                    resources: [
                      'Prasadam will be Provided',
                    ],
                  ),
                  SevaItem(
                    imageUrl:
                        'https://tirupatibalajitravels.co.in/wp-content/uploads/2024/02/Archana-Seva.webp',
                    title: 'Archana Seva',
                    description:
                        'The Meenakshi Temple complex is literally a city – one of the largest...',
                    price: '₹800',
                    resources: [
                      'Prasadam will be Provided',
                      'Video recording is available',
                    ],
                  ),
                  SevaItem(
                    imageUrl:
                        'https://www.ttdbookingonline.in/wp-content/uploads/2017/07/Abhishekam_Sevaa.jpg',
                    title: 'Abhishekam Seva',
                    description:
                        'The Meenakshi Temple complex is literally a city – one of the largest...',
                    price: '₹800',
                    resources: [
                      'Prasadam will be Provided',
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SevaItem extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String description;
  final String price;
  final List<String> resources;

  const SevaItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.price,
    required this.resources,
  });

  @override
  State<SevaItem> createState() => _SevaItemState();
}

class _SevaItemState extends State<SevaItem> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  widget.imageUrl,
                  height: 70,
                  width: 70,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 10),
                    if (widget.resources.isNotEmpty)
                      ...List.generate(
                        widget.resources.length,
                        (idx) => Text(
                          '${idx + 1}. ${widget.resources[idx]}',
                        ),
                      ),
                    5.hGap,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.price,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GradientBorderContainer(
                          height: 32,
                          width: 120,
                          gradientColors: const [
                            Color(0xFFFFEAAE),
                            Color(0xFFCD9738),
                          ],
                          borderRadius: 8,
                          padding: EdgeInsets.zero,
                          child: Text('Add'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

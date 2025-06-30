// import 'package:daiv/module/store/review/presentation/widget/review_widget.dart';
// import 'package:daiv/module/store_module/presentation/screen/review_list_screen.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:flutter/material.dart';
//
// import '../../../../utils/common_widgets/custom_app_bar.dart';
// import '../../../../utils/common_widgets/custom_button.dart';
// import '../../../../utils/constants/assets_path.dart';
// import '../widget/product_description_widget.dart';
// import '../widget/product_detail_widget.dart';
// import '../widget/product_specefication_widget.dart';
// import '../widget/similar_product_widget.dart';
// import 'arguments/product_details_args.dart';
//
// class ProductDetailScreen extends StatefulWidget {
//   const ProductDetailScreen({required this.args, super.key});
//
//   final ProductScreenArgs args;
//
//   @override
//   _ProductDetailScreenState createState() => _ProductDetailScreenState();
// }
//
// class _ProductDetailScreenState extends State<ProductDetailScreen> {
//   String? selectedCategory;
//   @override
//   Widget build(BuildContext context) {
//     final List<String> imageUrls = [
//       'https://asset.gecdesigns.com/img/wallpapers/cute-lord-ganesha-vector-illustration-lord-ganpati-images-happy-ganesh-chaturthi-sr05092407-cover.webp',
//       'https://via.placeholder.com/343x258.png?text=Image+2',
//       'https://via.placeholder.com/343x258.png?text=Image+3',
//       'https://via.placeholder.com/343x258.png?text=Image+3',
//     ];
//
//     final List<Map<String, String>> productDetails = [
//       {'brand': 'Units', 'description': '1.00 count'},
//     ];
//
//     final List<String> productDescriptions = [
//       '• Comprehensive Ganesh Puja Kit: Includes over 5 meticulously selected items essential for a traditional Ganesh Pujan.',
//       '• Premium Quality Components: Eachh item in the kit is highly quality materials to ensure authenticity and efficacy in your Ganpati Pooja.',
//       '• Convenient and Hassle- Free: Simplify your Ganesh Chaturthi Puja preparations with this all-in-one kit, designed for ease of use and convenience.',
//     ];
//     final List<Map<String, String>> productSpecefication = [
//       {'information': 'Manufacture:', 'specification': 'PH Online Services'},
//       {'information': 'Importer:', 'specification': 'Made in india'},
//       {'information': 'Packer:', 'specification': 'Pujahome Online Services'},
//       {'information': 'Item Weight:', 'specification': 'Made in india'},
//       {'information': 'Net Quantity:', 'specification': '1:00 count'},
//     ];
//
//     final List<Map<String, dynamic>> reviews = [
//       {
//         'reviewerName': 'Manoj Sharma',
//         'date': '11/10/2024',
//         'reviewText':
//             'The Puja Kit is really nice and affordable. They also sent which has all the steps of Ganesh Pooja',
//         'rating': 4,
//         'image': 'https://via.placeholder.com/343x258.png?text=Image+3',
//       },
//       {
//         'reviewerName': 'Nishita Priya',
//         'date': '12/07/2024',
//         'reviewText':
//             'The Puja Kit is really nice and affordable. They also sent which has all the steps of Ganesh Pooja',
//         'rating': 3,
//         'image': '',
//       },
//     ];
//     final List<Map<String, dynamic>> products = [
//       {
//         'name': 'Diwali Puja kit',
//         'rating': 5,
//         'price': '₹800',
//         'image': AssetsPath.product,
//         'productRating': '4.9 ratings'
//       },
//       {
//         'name': 'Festive Rangoli',
//         'rating': 5,
//         'price': '₹800',
//         'image': AssetsPath.kit,
//         'productRating': '4.9 ratings',
//       },
//     ];
//
//     return CustomScaffold(
//       appBar: CustomAppBar(
//         title: widget.args.samagriName,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 ProductDetailWidget(
//                   imageUrls: imageUrls,
//                   productName: widget.args.samagriName,
//                   categoryText: widget.args.categoryText,
//                   mrp: widget.args.amount,
//                   offer: widget.args.offer,
//                   price: widget.args.price,
//                   imagePath: widget.args.imagePath,
//                   rating: 4,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(
//                       left: 16.0, right: 16.0, top: 2.0, bottom: 2.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       ListView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         itemCount: productDetails.length,
//                         itemBuilder: (context, index) {
//                           return ProductDescriptionWidget(
//                             brand: productDetails[index]['brand']!,
//                             description: productDetails[index]['description']!,
//                           );
//                         },
//                       ),
//                       const SizedBox(height: 16),
//                       const Text(
//                         'Description About Product',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 8.0),
//                       for (var productDescriptions in productDescriptions)
//                         Text(
//                           productDescriptions,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.normal,
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 8),
//                 Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'Additional Information',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       ListView.builder(
//                         shrinkWrap: true,
//                         itemCount: productSpecefication.length,
//                         itemBuilder: (context, index) {
//                           return ProductSpeceficationWidget(
//                             information: productSpecefication[index]
//                                 ['information']!,
//                             specification: productSpecefication[index]
//                                 ['specification']!,
//                           );
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 8),
//                 Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'Reviews',
//                         style: TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       ListView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         itemCount: reviews.length,
//                         itemBuilder: (context, index) {
//                           return Column(
//                             children: [
//                               ReviewWidget(
//                                 reviewerName: reviews[index]['reviewerName']!,
//                                 reviewText: reviews[index]['reviewText']!,
//                                 rating: reviews[index]['rating']!,
//                                 reviewDate: reviews[index]['date']!,
//                                 profilePic: '',
//                               ),
//                               const SizedBox(height: 16),
//                             ],
//                           );
//                         },
//                       ),
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: TextButton(
//                           onPressed: () {},
//                           style: TextButton.styleFrom(
//                             padding: EdgeInsets.zero,
//                             minimumSize: const Size(0, 0),
//                             tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                           ),
//                           child: GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       ReviewScreen(), // Use the widget directly
//                                 ),
//                               );
//                             },
//                             child: const Text(
//                               "View All Reviews",
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: Colors.brown,
//                                 decoration: TextDecoration.underline,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       const Text(
//                         'Similar Products',
//                         style: TextStyle(
//                             fontSize: 24,
//                             color: Colors.black,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       SizedBox(
//                         height: 100,
//                         child: ListView.builder(
//                           scrollDirection: Axis.horizontal,
//                           itemCount: products.length,
//                           itemBuilder: (context, index) {
//                             return Padding(
//                               padding: const EdgeInsets.only(right: 12.0),
//                               child: SimilarProducts(
//                                 productName: products[index]['name']!,
//                                 rating: products[index]['rating']!,
//                                 productPrize: products[index]['price']!,
//                                 image: products[index]['image']!,
//                                 productRating: products[index]
//                                     ['productRating']!,
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           Text(
//                             widget.args.amount,
//                             style: const TextStyle(
//                                 fontSize: 24,
//                                 color: Colors.black,
//                                 fontWeight: FontWeight.bold),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: CommonElevatedButton(
//                               label: 'Add to cart',
//                               color: Colors.white,
//                               width: double.infinity,
//                               height: 42,
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//       // bottomNavigationBar: const FilterWidget(),
//     );
//   }
// }

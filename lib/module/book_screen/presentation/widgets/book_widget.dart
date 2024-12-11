import 'package:daiv/module/book_screen/presentation/screen/arguments/books_list_screen_args.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';

import '../screen/books_list_screen.dart';

// import '../screen/books_list_screen.dart';

class BookBannerWidget extends StatefulWidget {
  BookBannerWidget({required this.categoryName});

  final String categoryName;

  @override
  _BookBannerWidgetState createState() => _BookBannerWidgetState();
}

class _BookBannerWidgetState extends State<BookBannerWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    AssetsPath.Group3,
                    height: 30,
                    width: 30,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    widget.categoryName,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => BooksListScreen(
                              args: BooksListScreenArgs(
                                  categoryName: widget.categoryName),
                            )),
                  );
                },
                child: const Text(
                  'Show All',
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    color: Colors.brown,
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: 10),
          Container(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            AssetsPath.vrata,
                            width: 100,
                            height: 140,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(
                          width: 100,
                          child: Text(
                            'Indra and Vrata',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold, // Bold text
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 100,
                          child: Text(
                            'Rigveda',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.normal, // Normal text
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            AssetsPath.mytho2,
                            height: 140,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(
                          width: 100,
                          child: Text(
                            'Krishna and Kalki',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(
                          width: 100,
                          child: Text(
                            'Bhagavatha',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.normal, // Normal text
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            AssetsPath.mytho2,
                            height: 140,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(
                          width: 100,
                          child: Text(
                            'Matsya Avatar',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(
                          width: 100,
                          child: Text(
                            'Vyasa',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

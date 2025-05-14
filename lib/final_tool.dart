// // // // // // import 'package:flutter/material.dart';
// // // // // //
// // // // // // void main() {
// // // // // //   runApp(MaterialApp(
// // // // // //       debugShowCheckedModeBanner: false, home: SwipeTutorialPage()));
// // // // // // }
// // // // // //
// // // // // // class SwipeTutorialPage extends StatefulWidget {
// // // // // //   @override
// // // // // //   _SwipeTutorialPageState createState() => _SwipeTutorialPageState();
// // // // // // }
// // // // // //
// // // // // // class _SwipeTutorialPageState extends State<SwipeTutorialPage>
// // // // // //     with TickerProviderStateMixin {
// // // // // //   late PageController _pageController;
// // // // // //   int currentIndex = 0;
// // // // // //
// // // // // //   bool hasSwipedRight = false;
// // // // // //   bool hasSwipedLeft = false;
// // // // // //
// // // // // //   late AnimationController _pulseController;
// // // // // //   late Animation<double> _pulseAnimation;
// // // // // //
// // // // // //   final List<Map<String, String>> deities = [
// // // // // //     {
// // // // // //       'name': 'Krishna',
// // // // // //       'image':
// // // // // //           'https://i.pinimg.com/736x/c3/a1/05/c3a105435a7f016b34ec83820ffea930.jpg'
// // // // // //     },
// // // // // //     {
// // // // // //       'name': 'Durga',
// // // // // //       'image':
// // // // // //           'https://thumbs.dreamstime.com/b/lord-radha-krishna-beautiful-wallpaper-hindu-god-radha-krishna-wallpaper-colorful-background-163714569.jpg',
// // // // // //     },
// // // // // //     {
// // // // // //       'name': 'Ganesha',
// // // // // //       'image':
// // // // // //           'https://i.pinimg.com/736x/c3/a1/05/c3a105435a7f016b34ec83820ffea930.jpg'
// // // // // //     },
// // // // // //   ];
// // // // // //
// // // // // //   @override
// // // // // //   void initState() {
// // // // // //     super.initState();
// // // // // //     _pageController = PageController(viewportFraction: 0.85);
// // // // // //
// // // // // //     _pulseController = AnimationController(
// // // // // //       vsync: this,
// // // // // //       duration: Duration(milliseconds: 800),
// // // // // //     )..repeat(reverse: true);
// // // // // //
// // // // // //     _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
// // // // // //       CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
// // // // // //     );
// // // // // //   }
// // // // // //
// // // // // //   @override
// // // // // //   void dispose() {
// // // // // //     _pageController.dispose();
// // // // // //     _pulseController.dispose();
// // // // // //     super.dispose();
// // // // // //   }
// // // // // //
// // // // // //   void _handlePageChange(int newIndex) {
// // // // // //     if (newIndex > currentIndex && !hasSwipedRight) {
// // // // // //       setState(() {
// // // // // //         hasSwipedRight = true;
// // // // // //       });
// // // // // //     } else if (newIndex < currentIndex && hasSwipedRight && !hasSwipedLeft) {
// // // // // //       setState(() {
// // // // // //         hasSwipedLeft = true;
// // // // // //       });
// // // // // //     }
// // // // // //     setState(() {
// // // // // //       currentIndex = newIndex;
// // // // // //     });
// // // // // //   }
// // // // // //
// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Scaffold(
// // // // // //       backgroundColor: Colors.black,
// // // // // //       body: Stack(
// // // // // //         children: [
// // // // // //           NotificationListener<ScrollNotification>(
// // // // // //             onNotification: (notification) {
// // // // // //               if (notification is ScrollUpdateNotification) {
// // // // // //                 // Show the second tooltip while swiping right
// // // // // //                 if (notification.metrics.pixels > 0 && !hasSwipedRight) {
// // // // // //                   setState(() {
// // // // // //                     hasSwipedRight = true;
// // // // // //                   });
// // // // // //                 }
// // // // // //
// // // // // //                 // Show the third tooltip while swiping left after right swipe
// // // // // //                 if (notification.metrics.pixels < 0 &&
// // // // // //                     hasSwipedRight &&
// // // // // //                     !hasSwipedLeft) {
// // // // // //                   setState(() {
// // // // // //                     hasSwipedLeft = true;
// // // // // //                   });
// // // // // //                 }
// // // // // //               }
// // // // // //               return true;
// // // // // //             },
// // // // // //             child: PageView.builder(
// // // // // //               controller: _pageController,
// // // // // //               itemCount: deities.length,
// // // // // //               onPageChanged: _handlePageChange,
// // // // // //               itemBuilder: (context, index) {
// // // // // //                 final deity = deities[index];
// // // // // //                 return Padding(
// // // // // //                   padding:
// // // // // //                       const EdgeInsets.symmetric(vertical: 100, horizontal: 10),
// // // // // //                   child: Card(
// // // // // //                     elevation: 8,
// // // // // //                     shape: RoundedRectangleBorder(
// // // // // //                         borderRadius: BorderRadius.circular(20)),
// // // // // //                     clipBehavior: Clip.hardEdge,
// // // // // //                     child: Stack(
// // // // // //                       fit: StackFit.expand,
// // // // // //                       children: [
// // // // // //                         Image.network(deity['image']!, fit: BoxFit.cover),
// // // // // //                         Container(
// // // // // //                           alignment: Alignment.bottomCenter,
// // // // // //                           padding: EdgeInsets.all(16),
// // // // // //                           decoration: BoxDecoration(
// // // // // //                             gradient: LinearGradient(
// // // // // //                               colors: [
// // // // // //                                 Colors.transparent,
// // // // // //                                 Colors.black.withOpacity(0.7)
// // // // // //                               ],
// // // // // //                               begin: Alignment.topCenter,
// // // // // //                               end: Alignment.bottomCenter,
// // // // // //                             ),
// // // // // //                           ),
// // // // // //                           child: Text(
// // // // // //                             deity['name']!,
// // // // // //                             style: TextStyle(
// // // // // //                               fontSize: 24,
// // // // // //                               color: Colors.white,
// // // // // //                               fontWeight: FontWeight.bold,
// // // // // //                             ),
// // // // // //                           ),
// // // // // //                         )
// // // // // //                       ],
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 );
// // // // // //               },
// // // // // //             ),
// // // // // //           ),
// // // // // //
// // // // // //           // Swipe Right tooltip (first)
// // // // // //           if (!hasSwipedRight)
// // // // // //             Positioned(
// // // // // //               bottom: 120,
// // // // // //               right: 30,
// // // // // //               child: ScaleTransition(
// // // // // //                 scale: _pulseAnimation,
// // // // // //                 child: Transform.rotate(
// // // // // //                   angle: 0.1,
// // // // // //                   child:
// // // // // //                       TooltipCard(message: "Swipe Right to see\nprevious God"),
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ),
// // // // // //
// // // // // //           // Swipe Left tooltip (after right swipe)
// // // // // //           if (hasSwipedRight && !hasSwipedLeft)
// // // // // //             Positioned(
// // // // // //               top: 120,
// // // // // //               left: 30,
// // // // // //               child: ScaleTransition(
// // // // // //                 scale: _pulseAnimation,
// // // // // //                 child: Transform.rotate(
// // // // // //                   angle: -0.1,
// // // // // //                   child: TooltipCard(message: "Swipe Left to see\nnext God"),
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ),
// // // // // //         ],
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }
// // // // // //
// // // // // // class TooltipCard extends StatelessWidget {
// // // // // //   final String message;
// // // // // //
// // // // // //   const TooltipCard({required this.message});
// // // // // //
// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Material(
// // // // // //       color: Colors.transparent,
// // // // // //       elevation: 6,
// // // // // //       child: Container(
// // // // // //         width: 340,
// // // // // //         height: 600,
// // // // // //         padding: EdgeInsets.all(16),
// // // // // //         decoration: BoxDecoration(
// // // // // //           color: Colors.black.withOpacity(0.85),
// // // // // //           borderRadius: BorderRadius.circular(20),
// // // // // //         ),
// // // // // //         child: Column(
// // // // // //           mainAxisSize: MainAxisSize.min,
// // // // // //           children: [
// // // // // //             Icon(Icons.swipe, color: Colors.white, size: 36),
// // // // // //             SizedBox(height: 8),
// // // // // //             Text(
// // // // // //               message,
// // // // // //               textAlign: TextAlign.center,
// // // // // //               style: TextStyle(color: Colors.white, fontSize: 16),
// // // // // //             ),
// // // // // //           ],
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }
// // // // // import 'package:flutter/material.dart';
// // // // //
// // // // // void main() {
// // // // //   runApp(MaterialApp(
// // // // //       debugShowCheckedModeBanner: false, home: SwipeTutorialPage()));
// // // // // }
// // // // //
// // // // // class SwipeTutorialPage extends StatefulWidget {
// // // // //   @override
// // // // //   _SwipeTutorialPageState createState() => _SwipeTutorialPageState();
// // // // // }
// // // // //
// // // // // class _SwipeTutorialPageState extends State<SwipeTutorialPage>
// // // // //     with TickerProviderStateMixin {
// // // // //   late PageController _pageController;
// // // // //   int currentIndex = 0;
// // // // //
// // // // //   bool hasSwipedRight = false;
// // // // //   bool hasSwipedLeft = false;
// // // // //
// // // // //   late AnimationController _pulseController;
// // // // //   late Animation<double> _pulseAnimation;
// // // // //
// // // // //   final List<Map<String, String>> deities = [
// // // // //     {
// // // // //       'name': 'Krishna',
// // // // //       'image':
// // // // //           'https://i.pinimg.com/736x/c3/a1/05/c3a105435a7f016b34ec83820ffea930.jpg'
// // // // //     },
// // // // //     {
// // // // //       'name': 'Durga',
// // // // //       'image':
// // // // //           'https://thumbs.dreamstime.com/b/lord-radha-krishna-beautiful-wallpaper-hindu-god-radha-krishna-wallpaper-colorful-background-163714569.jpg',
// // // // //     },
// // // // //     {
// // // // //       'name': 'Ganesha',
// // // // //       'image':
// // // // //           'https://i.pinimg.com/736x/c3/a1/05/c3a105435a7f016b34ec83820ffea930.jpg'
// // // // //     },
// // // // //   ];
// // // // //
// // // // //   @override
// // // // //   void initState() {
// // // // //     super.initState();
// // // // //     _pageController = PageController(viewportFraction: 0.85);
// // // // //
// // // // //     _pulseController = AnimationController(
// // // // //       vsync: this,
// // // // //       duration: Duration(milliseconds: 800),
// // // // //     )..repeat(reverse: true);
// // // // //
// // // // //     _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
// // // // //       CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
// // // // //     );
// // // // //   }
// // // // //
// // // // //   @override
// // // // //   void dispose() {
// // // // //     _pageController.dispose();
// // // // //     _pulseController.dispose();
// // // // //     super.dispose();
// // // // //   }
// // // // //
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Scaffold(
// // // // //       backgroundColor: Colors.black,
// // // // //       body: Stack(
// // // // //         children: [
// // // // //           PageView.builder(
// // // // //             controller: _pageController,
// // // // //             itemCount: deities.length,
// // // // //             onPageChanged: (index) {
// // // // //               setState(() {
// // // // //                 currentIndex = index;
// // // // //               });
// // // // //             },
// // // // //             itemBuilder: (context, index) {
// // // // //               final deity = deities[index];
// // // // //               return Padding(
// // // // //                 padding:
// // // // //                     const EdgeInsets.symmetric(vertical: 100, horizontal: 10),
// // // // //                 child: Card(
// // // // //                   elevation: 8,
// // // // //                   shape: RoundedRectangleBorder(
// // // // //                       borderRadius: BorderRadius.circular(20)),
// // // // //                   clipBehavior: Clip.hardEdge,
// // // // //                   child: Stack(
// // // // //                     fit: StackFit.expand,
// // // // //                     children: [
// // // // //                       Image.network(deity['image']!, fit: BoxFit.cover),
// // // // //                       Container(
// // // // //                         alignment: Alignment.bottomCenter,
// // // // //                         padding: EdgeInsets.all(16),
// // // // //                         decoration: BoxDecoration(
// // // // //                           gradient: LinearGradient(
// // // // //                             colors: [
// // // // //                               Colors.transparent,
// // // // //                               Colors.black.withOpacity(0.7)
// // // // //                             ],
// // // // //                             begin: Alignment.topCenter,
// // // // //                             end: Alignment.bottomCenter,
// // // // //                           ),
// // // // //                         ),
// // // // //                         child: Text(
// // // // //                           deity['name']!,
// // // // //                           style: const TextStyle(
// // // // //                             fontSize: 24,
// // // // //                             color: Colors.white,
// // // // //                             fontWeight: FontWeight.bold,
// // // // //                           ),
// // // // //                         ),
// // // // //                       )
// // // // //                     ],
// // // // //                   ),
// // // // //                 ),
// // // // //               );
// // // // //             },
// // // // //           ),
// // // // //
// // // // //           // Tooltip 1: swipe right
// // // // //           if (!hasSwipedRight)
// // // // //             Positioned(
// // // // //               bottom: 120,
// // // // //               right: 30,
// // // // //               child: ScaleTransition(
// // // // //                 scale: _pulseAnimation,
// // // // //                 child: Transform.rotate(
// // // // //                   angle: 0.1,
// // // // //                   child: TooltipCard(
// // // // //                     message: "Swipe Right to see\nprevious God",
// // // // //                     onSwiped: (direction) {
// // // // //                       if (direction == SwipeDirection.right) {
// // // // //                         setState(() {
// // // // //                           hasSwipedRight = true;
// // // // //                         });
// // // // //                       }
// // // // //                     },
// // // // //                   ),
// // // // //                 ),
// // // // //               ),
// // // // //             ),
// // // // //
// // // // //           // Tooltip 2: swipe left
// // // // //           if (hasSwipedRight && !hasSwipedLeft)
// // // // //             Positioned(
// // // // //               bottom: 120,
// // // // //               left: 30,
// // // // //               child: ScaleTransition(
// // // // //                 scale: _pulseAnimation,
// // // // //                 child: TooltipCard(
// // // // //                   message: "Swipe Left to see\nnext God",
// // // // //                   onSwiped: (direction) {
// // // // //                     if (direction == SwipeDirection.left) {
// // // // //                       setState(() {
// // // // //                         hasSwipedLeft = true;
// // // // //                       });
// // // // //                     }
// // // // //                   },
// // // // //                 ),
// // // // //               ),
// // // // //             ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }
// // // // //
// // // // // enum SwipeDirection { left, right }
// // // // //
// // // // // class TooltipCard extends StatefulWidget {
// // // // //   final String message;
// // // // //   final void Function(SwipeDirection direction) onSwiped;
// // // // //
// // // // //   const TooltipCard({required this.message, required this.onSwiped});
// // // // //
// // // // //   @override
// // // // //   State<TooltipCard> createState() => _TooltipCardState();
// // // // // }
// // // // //
// // // // // class _TooltipCardState extends State<TooltipCard> {
// // // // //   double dragStartX = 0;
// // // // //
// // // // //   void _handleDragStart(DragStartDetails details) {
// // // // //     dragStartX = details.globalPosition.dx;
// // // // //   }
// // // // //
// // // // //   void _handleDragEnd(DragEndDetails details) {
// // // // //     // reset
// // // // //     dragStartX = 0;
// // // // //   }
// // // // //
// // // // //   void _handleDragUpdate(DragUpdateDetails details) {
// // // // //     double delta = details.globalPosition.dx - dragStartX;
// // // // //
// // // // //     if (delta > 80) {
// // // // //       widget.onSwiped(SwipeDirection.right);
// // // // //     } else if (delta < -80) {
// // // // //       widget.onSwiped(SwipeDirection.left);
// // // // //     }
// // // // //   }
// // // // //
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return GestureDetector(
// // // // //       onHorizontalDragStart: _handleDragStart,
// // // // //       onHorizontalDragUpdate: _handleDragUpdate,
// // // // //       onHorizontalDragEnd: _handleDragEnd,
// // // // //       child: Material(
// // // // //         color: Colors.transparent,
// // // // //         elevation: 6,
// // // // //         child: Container(
// // // // //           width: 240,
// // // // //           height: 500,
// // // // //           padding: EdgeInsets.all(16),
// // // // //           decoration: BoxDecoration(
// // // // //             color: Colors.black.withOpacity(0.85),
// // // // //             borderRadius: BorderRadius.circular(20),
// // // // //           ),
// // // // //           child: Column(
// // // // //             mainAxisSize: MainAxisSize.min,
// // // // //             children: [
// // // // //               const Icon(Icons.swipe, color: Colors.white, size: 36),
// // // // //               const SizedBox(height: 8),
// // // // //               Text(
// // // // //                 widget.message,
// // // // //                 textAlign: TextAlign.center,
// // // // //                 style: TextStyle(color: Colors.white, fontSize: 16),
// // // // //               ),
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }
// // // //
// // // //
// // // // import 'package:flutter/material.dart';
// // // //
// // // // void main() {
// // // //   runApp(MaterialApp(
// // // //     debugShowCheckedModeBanner: false,
// // // //     home: SwipeTutorialPage(),
// // // //   ));
// // // // }
// // // //
// // // // class SwipeTutorialPage extends StatefulWidget {
// // // //   @override
// // // //   _SwipeTutorialPageState createState() => _SwipeTutorialPageState();
// // // // }
// // // //
// // // // class _SwipeTutorialPageState extends State<SwipeTutorialPage>
// // // //     with TickerProviderStateMixin {
// // // //   late PageController _pageController;
// // // //   int currentIndex = 0;
// // // //
// // // //   bool hasTappedAvatar = false;
// // // //   bool hasSwipedRight = false;
// // // //   bool hasSwipedLeft = false;
// // // //   bool hasTappedBottomIcon = false;
// // // //
// // // //   late AnimationController _pulseController;
// // // //   late Animation<double> _pulseAnimation;
// // // //
// // // //   final List<Map<String, String>> deities = [
// // // //     {
// // // //       'name': 'Ganesha',
// // // //       'image':
// // // //       'https://i.pinimg.com/736x/c3/a1/05/c3a105435a7f016b34ec83820ffea930.jpg',
// // // //     },
// // // //     {
// // // //       'name': 'Durga',
// // // //       'image':
// // // //       'https://thumbs.dreamstime.com/b/lord-radha-krishna-beautiful-wallpaper-hindu-god-radha-krishna-wallpaper-colorful-background-163714569.jpg',
// // // //     },
// // // //     {
// // // //       'name': 'Shiva',
// // // //       'image':
// // // //       'https://i.pinimg.com/originals/f2/8a/62/f28a62a899a99fd46997f86f8e0e8a9c.jpg',
// // // //     },
// // // //   ];
// // // //
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     _pageController = PageController(viewportFraction: 0.85);
// // // //
// // // //     _pulseController = AnimationController(
// // // //       vsync: this,
// // // //       duration: Duration(milliseconds: 800),
// // // //     )..repeat(reverse: true);
// // // //
// // // //     _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
// // // //       CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
// // // //     );
// // // //   }
// // // //
// // // //   @override
// // // //   void dispose() {
// // // //     _pageController.dispose();
// // // //     _pulseController.dispose();
// // // //     super.dispose();
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       backgroundColor: Colors.black,
// // // //       body: Stack(
// // // //         children: [
// // // //           PageView.builder(
// // // //             controller: _pageController,
// // // //             itemCount: deities.length,
// // // //             onPageChanged: (index) {
// // // //               setState(() {
// // // //                 currentIndex = index;
// // // //               });
// // // //             },
// // // //             itemBuilder: (context, index) {
// // // //               final deity = deities[index];
// // // //               return Padding(
// // // //                 padding:
// // // //                 const EdgeInsets.symmetric(vertical: 100, horizontal: 10),
// // // //                 child: Card(
// // // //                   elevation: 8,
// // // //                   shape: RoundedRectangleBorder(
// // // //                       borderRadius: BorderRadius.circular(20)),
// // // //                   clipBehavior: Clip.hardEdge,
// // // //                   child: Stack(
// // // //                     fit: StackFit.expand,
// // // //                     children: [
// // // //                       Image.network(deity['image']!, fit: BoxFit.cover),
// // // //                       Container(
// // // //                         alignment: Alignment.bottomCenter,
// // // //                         padding: EdgeInsets.all(16),
// // // //                         decoration: BoxDecoration(
// // // //                           gradient: LinearGradient(
// // // //                             colors: [
// // // //                               Colors.transparent,
// // // //                               Colors.black.withOpacity(0.7)
// // // //                             ],
// // // //                             begin: Alignment.topCenter,
// // // //                             end: Alignment.bottomCenter,
// // // //                           ),
// // // //                         ),
// // // //                         child: Text(
// // // //                           deity['name']!,
// // // //                           style: TextStyle(
// // // //                             fontSize: 24,
// // // //                             color: Colors.white,
// // // //                             fontWeight: FontWeight.bold,
// // // //                           ),
// // // //                         ),
// // // //                       )
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //
// // // //           // Tooltip 1: Tap on Avatar (first step)
// // // //           if (!hasTappedAvatar)
// // // //             Positioned(
// // // //               top: 120,
// // // //               left: MediaQuery.of(context).size.width / 2 - 120,
// // // //               child: ScaleTransition(
// // // //                 scale: _pulseAnimation,
// // // //                 child: GestureDetector(
// // // //                   onTap: () {
// // // //                     setState(() {
// // // //                       hasTappedAvatar = true;
// // // //                     });
// // // //                   },
// // // //                   child: TooltipCard(
// // // //                     message:
// // // //                     "Tap on the God in center\n to Replace it with one\n of your choice",
// // // //                     onSwiped: (_) {},
// // // //                   ),
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //
// // // //           // Tooltip 2: swipe right
// // // //           if (hasTappedAvatar && !hasSwipedRight)
// // // //             Positioned(
// // // //               bottom: 120,
// // // //               right: 30,
// // // //               child: ScaleTransition(
// // // //                 scale: _pulseAnimation,
// // // //                 child: Transform.rotate(
// // // //                   angle: 0.1,
// // // //                   child: TooltipCard(
// // // //                     message: "Swipe Right to see\nprevious God",
// // // //                     onSwiped: (direction) {
// // // //                       if (direction == SwipeDirection.right) {
// // // //                         setState(() {
// // // //                           hasSwipedRight = true;
// // // //                         });
// // // //                       }
// // // //                     },
// // // //                   ),
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //
// // // //           // Tooltip 3: swipe left
// // // //           if (hasTappedAvatar && hasSwipedRight && !hasSwipedLeft)
// // // //             Positioned(
// // // //               bottom: 120,
// // // //               left: 30,
// // // //               child: ScaleTransition(
// // // //                 scale: _pulseAnimation,
// // // //                 child: TooltipCard(
// // // //                   message: "Swipe Left to see\nnext God",
// // // //                   onSwiped: (direction) {
// // // //                     if (direction == SwipeDirection.left) {
// // // //                       setState(() {
// // // //                         hasSwipedLeft = true;
// // // //                       });
// // // //                     }
// // // //                   },
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //
// // // //           // Tooltip 4: bottom icon (e.g. Shankh)
// // // //           if (hasSwipedRight && hasSwipedLeft && !hasTappedBottomIcon)
// // // //             Positioned(
// // // //               bottom: 60,
// // // //               left: MediaQuery.of(context).size.width / 2 - 120,
// // // //               child: ScaleTransition(
// // // //                 scale: _pulseAnimation,
// // // //                 child: GestureDetector(
// // // //                   onTap: () {
// // // //                     setState(() {
// // // //                       hasTappedBottomIcon = true;
// // // //                     });
// // // //                   },
// // // //                   child: TooltipCard(
// // // //                     message: "Tap on Shankh\nto play",
// // // //                     onSwiped: (_) {},
// // // //                   ),
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // // //
// // // // enum SwipeDirection { left, right }
// // // //
// // // // class TooltipCard extends StatefulWidget {
// // // //   final String message;
// // // //   final void Function(SwipeDirection direction) onSwiped;
// // // //
// // // //   const TooltipCard({required this.message, required this.onSwiped});
// // // //
// // // //   @override
// // // //   State<TooltipCard> createState() => _TooltipCardState();
// // // // }
// // // //
// // // // class _TooltipCardState extends State<TooltipCard> {
// // // //   double dragStartX = 0;
// // // //
// // // //   void _handleDragStart(DragStartDetails details) {
// // // //     dragStartX = details.globalPosition.dx;
// // // //   }
// // // //
// // // //   void _handleDragEnd(DragEndDetails details) {
// // // //     dragStartX = 0;
// // // //   }
// // // //
// // // //   void _handleDragUpdate(DragUpdateDetails details) {
// // // //     double delta = details.globalPosition.dx - dragStartX;
// // // //
// // // //     if (delta > 80) {
// // // //       widget.onSwiped(SwipeDirection.right);
// // // //     } else if (delta < -80) {
// // // //       widget.onSwiped(SwipeDirection.left);
// // // //     }
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return GestureDetector(
// // // //       onHorizontalDragStart: _handleDragStart,
// // // //       onHorizontalDragUpdate: _handleDragUpdate,
// // // //       onHorizontalDragEnd: _handleDragEnd,
// // // //       child: Material(
// // // //         color: Colors.transparent,
// // // //         elevation: 6,
// // // //         child: Container(
// // // //           width: 240,
// // // //           padding: EdgeInsets.all(16),
// // // //           decoration: BoxDecoration(
// // // //             color: Colors.black.withOpacity(0.85),
// // // //             borderRadius: BorderRadius.circular(20),
// // // //           ),
// // // //           child: Column(
// // // //             mainAxisSize: MainAxisSize.min,
// // // //             children: [
// // // //               Icon(Icons.swipe, color: Colors.white, size: 36),
// // // //               SizedBox(height: 8),
// // // //               Text(
// // // //                 widget.message,
// // // //                 textAlign: TextAlign.center,
// // // //                 style: TextStyle(color: Colors.white, fontSize: 16),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // //
// // // import 'package:flutter/material.dart';
// // //
// // // void main() {
// // //   runApp(MaterialApp(debugShowCheckedModeBanner: false, home: SwipeTutorialPage()));
// // // }
// // //
// // // class SwipeTutorialPage extends StatefulWidget {
// // //   @override
// // //   _SwipeTutorialPageState createState() => _SwipeTutorialPageState();
// // // }
// // //
// // // class _SwipeTutorialPageState extends State<SwipeTutorialPage> with TickerProviderStateMixin {
// // //   late PageController _pageController;
// // //   int currentIndex = 0;
// // //
// // //   bool hasTappedAvatar = false;
// // //   bool hasSwipedRight = false;
// // //   bool hasSwipedLeft = false;
// // //   bool hasTappedBottomIcon = false;
// // //
// // //   late AnimationController _pulseController;
// // //   late Animation<double> _pulseAnimation;
// // //
// // //   final List<Map<String, String>> deities = [
// // //     {
// // //       'name': 'Krishna',
// // //       'image': 'https://i.pinimg.com/736x/c3/a1/05/c3a105435a7f016b34ec83820ffea930.jpg'
// // //     },
// // //     {
// // //       'name': 'Durga',
// // //       'image': 'https://thumbs.dreamstime.com/b/lord-radha-krishna-beautiful-wallpaper-hindu-god-radha-krishna-wallpaper-colorful-background-163714569.jpg',
// // //     },
// // //     {
// // //       'name': 'Ganesha',
// // //       'image': 'https://i.pinimg.com/736x/c3/a1/05/c3a105435a7f016b34ec83820ffea930.jpg'
// // //     },
// // //   ];
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _pageController = PageController(viewportFraction: 0.85);
// // //
// // //     _pulseController = AnimationController(
// // //       vsync: this,
// // //       duration: Duration(milliseconds: 800),
// // //     )..repeat(reverse: true);
// // //
// // //     _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
// // //       CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
// // //     );
// // //   }
// // //
// // //   @override
// // //   void dispose() {
// // //     _pageController.dispose();
// // //     _pulseController.dispose();
// // //     super.dispose();
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: Colors.black,
// // //       body: Stack(
// // //         children: [
// // //           Column(
// // //             children: [
// // //               SizedBox(height: 60),
// // //               // CircleAvatars Row
// // //               SizedBox(
// // //                 height: 60,
// // //                 child: ListView.builder(
// // //                   scrollDirection: Axis.horizontal,
// // //                   itemCount: deities.length,
// // //                   itemBuilder: (context, index) {
// // //                     final deity = deities[index];
// // //                     return GestureDetector(
// // //                       onTap: () {
// // //                         setState(() {
// // //                           _pageController.jumpToPage(index);
// // //                           hasTappedAvatar = true;
// // //                         });
// // //                       },
// // //                       child: Padding(
// // //                         padding: const EdgeInsets.symmetric(horizontal: 8),
// // //                         child: CircleAvatar(
// // //                           radius: 28,
// // //                           backgroundImage: NetworkImage(deity['image']!),
// // //                         ),
// // //                       ),
// // //                     );
// // //                   },
// // //                 ),
// // //               ),
// // //               SizedBox(height: 20),
// // //               // Deity Cards
// // //               Expanded(
// // //                 child: PageView.builder(
// // //                   controller: _pageController,
// // //                   itemCount: deities.length,
// // //                   onPageChanged: (index) {
// // //                     setState(() {
// // //                       currentIndex = index;
// // //                     });
// // //                   },
// // //                   itemBuilder: (context, index) {
// // //                     final deity = deities[index];
// // //                     return Padding(
// // //                       padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 10),
// // //                       child: Card(
// // //                         elevation: 8,
// // //                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// // //                         clipBehavior: Clip.hardEdge,
// // //                         child: Stack(
// // //                           fit: StackFit.expand,
// // //                           children: [
// // //                             Image.network(deity['image']!, fit: BoxFit.cover),
// // //                             Container(
// // //                               alignment: Alignment.bottomCenter,
// // //                               padding: EdgeInsets.all(16),
// // //                               decoration: BoxDecoration(
// // //                                 gradient: LinearGradient(
// // //                                   colors: [
// // //                                     Colors.transparent,
// // //                                     Colors.black.withOpacity(0.7)
// // //                                   ],
// // //                                   begin: Alignment.topCenter,
// // //                                   end: Alignment.bottomCenter,
// // //                                 ),
// // //                               ),
// // //                               child: Text(
// // //                                 deity['name']!,
// // //                                 style: TextStyle(
// // //                                   fontSize: 24,
// // //                                   color: Colors.white,
// // //                                   fontWeight: FontWeight.bold,
// // //                                 ),
// // //                               ),
// // //                             )
// // //                           ],
// // //                         ),
// // //                       ),
// // //                     );
// // //                   },
// // //                 ),
// // //               ),
// // //
// // //               // Bottom bar (e.g., shankh icon)
// // //               Container(
// // //                 height: 80,
// // //                 color: Colors.grey[900],
// // //                 child: Row(
// // //                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// // //                   children: [
// // //                     IconButton(
// // //                       icon: Icon(Icons.music_note, color: Colors.orange, size: 36),
// // //                       onPressed: () {
// // //                         setState(() {
// // //                           hasTappedBottomIcon = true;
// // //                         });
// // //                       },
// // //                     ),
// // //                     Icon(Icons.spa, color: Colors.yellow, size: 36),
// // //                     Icon(Icons.emoji_emotions, color: Colors.amber, size: 36),
// // //                   ],
// // //                 ),
// // //               )
// // //             ],
// // //           ),
// // //
// // //           // Tooltip 1: Tap Avatar
// // //           if (!hasTappedAvatar)
// // //             Positioned(
// // //               top: 40,
// // //               left: MediaQuery.of(context).size.width / 2 - 120,
// // //               child: ScaleTransition(
// // //                 scale: _pulseAnimation,
// // //                 child: TooltipCard(
// // //                   message: "Tap on the God in center\n to Replace it with one\n of your choice",
// // //                   onSwiped: (_) {},
// // //                 ),
// // //               ),
// // //             ),
// // //
// // //           // Tooltip 2: Swipe Right
// // //           if (hasTappedAvatar && !hasSwipedRight)
// // //             Positioned(
// // //               bottom: 120,
// // //               right: 30,
// // //               child: ScaleTransition(
// // //                 scale: _pulseAnimation,
// // //                 child: Transform.rotate(
// // //                   angle: 0.1,
// // //                   child: TooltipCard(
// // //                     message: "Swipe Right to see\nprevious God",
// // //                     onSwiped: (direction) {
// // //                       if (direction == SwipeDirection.right) {
// // //                         setState(() {
// // //                           hasSwipedRight = true;
// // //                         });
// // //                       }
// // //                     },
// // //                   ),
// // //                 ),
// // //               ),
// // //             ),
// // //
// // //           // Tooltip 3: Swipe Left
// // //           if (hasSwipedRight && !hasSwipedLeft)
// // //             Positioned(
// // //               bottom: 120,
// // //               left: 30,
// // //               child: ScaleTransition(
// // //                 scale: _pulseAnimation,
// // //                 child: TooltipCard(
// // //                   message: "Swipe Left to see\nnext God",
// // //                   onSwiped: (direction) {
// // //                     if (direction == SwipeDirection.left) {
// // //                       setState(() {
// // //                         hasSwipedLeft = true;
// // //                       });
// // //                     }
// // //                   },
// // //                 ),
// // //               ),
// // //             ),
// // //
// // //           // Tooltip 4: Tap bottom icon (Shankh)
// // //           if (hasSwipedLeft && !hasTappedBottomIcon)
// // //             Positioned(
// // //               bottom: 100,
// // //               left: MediaQuery.of(context).size.width / 2 - 120,
// // //               child: ScaleTransition(
// // //                 scale: _pulseAnimation,
// // //                 child: TooltipCard(
// // //                   message: "Tap on Shankh\nto play",
// // //                   onSwiped: (_) {},
// // //                 ),
// // //               ),
// // //             ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
// // //
// // // enum SwipeDirection { left, right }
// // //
// // // class TooltipCard extends StatefulWidget {
// // //   final String message;
// // //   final void Function(SwipeDirection direction) onSwiped;
// // //
// // //   const TooltipCard({required this.message, required this.onSwiped});
// // //
// // //   @override
// // //   State<TooltipCard> createState() => _TooltipCardState();
// // // }
// // //
// // // class _TooltipCardState extends State<TooltipCard> {
// // //   double dragStartX = 0;
// // //
// // //   void _handleDragStart(DragStartDetails details) {
// // //     dragStartX = details.globalPosition.dx;
// // //   }
// // //
// // //   void _handleDragEnd(DragEndDetails details) {
// // //     dragStartX = 0;
// // //   }
// // //
// // //   void _handleDragUpdate(DragUpdateDetails details) {
// // //     double delta = details.globalPosition.dx - dragStartX;
// // //
// // //     if (delta > 80) {
// // //       widget.onSwiped(SwipeDirection.right);
// // //     } else if (delta < -80) {
// // //       widget.onSwiped(SwipeDirection.left);
// // //     }
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return GestureDetector(
// // //       onHorizontalDragStart: _handleDragStart,
// // //       onHorizontalDragUpdate: _handleDragUpdate,
// // //       onHorizontalDragEnd: _handleDragEnd,
// // //       child: Material(
// // //         color: Colors.transparent,
// // //         elevation: 6,
// // //         child: Container(
// // //           width: 240,
// // //           padding: EdgeInsets.all(16),
// // //           decoration: BoxDecoration(
// // //             color: Colors.black.withOpacity(0.85),
// // //             borderRadius: BorderRadius.circular(20),
// // //           ),
// // //           child: Column(
// // //             mainAxisSize: MainAxisSize.min,
// // //             children: [
// // //               Icon(Icons.swipe, color: Colors.white, size: 36),
// // //               SizedBox(height: 8),
// // //               Text(
// // //                 widget.message,
// // //                 textAlign: TextAlign.center,
// // //                 style: TextStyle(color: Colors.white, fontSize: 16),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// //
// // import 'package:daiv/module/favourites/presentation/screens/book_seemore_screen.dart';
// // import 'package:daiv/utils/constants/assets_path.dart';
// // import 'package:daiv/utils/extensions/num_extensions.dart';
// // import 'package:flutter/material.dart';
// // import 'package:lottie/lottie.dart';
// //
// //
// //
// // class SwipeTutorialPage extends StatefulWidget {
// //   @override
// //   _SwipeTutorialPageState createState() => _SwipeTutorialPageState();
// // }
// //
// // class _SwipeTutorialPageState extends State<SwipeTutorialPage>
// //     with TickerProviderStateMixin {
// //   late PageController _pageController;
// //   int currentIndex = 0;
// //
// //   bool hasSwipedRight = false;
// //   bool hasSwipedLeft = false;
// //   bool hasTappedAvatar = false;
// //
// //   late AnimationController _pulseController;
// //   late Animation<double> _pulseAnimation;
// //
// //   final List<Map<String, String>> deities = [
// //     {
// //       'name': 'Ganesha',
// //       'image':
// //       'https://i.pinimg.com/736x/c3/a1/05/c3a105435a7f016b34ec83820ffea930.jpg'
// //     },
// //     {
// //       'name': 'Lakshmi',
// //       'image':
// //       'https://thumbs.dreamstime.com/b/lord-radha-krishna-beautiful-wallpaper-hindu-god-radha-krishna-wallpaper-colorful-background-163714569.jpg',
// //     },
// //     {
// //       'name': 'Shiva',
// //       'image':
// //       'https://i.pinimg.com/736x/c3/a1/05/c3a105435a7f016b34ec83820ffea930.jpg'
// //     },
// //   ];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _pageController = PageController(viewportFraction: 0.85);
// //
// //     _pulseController = AnimationController(
// //       vsync: this,
// //       duration: Duration(milliseconds: 800),
// //     )..repeat(reverse: true);
// //
// //     _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
// //       CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
// //     );
// //   }
// //
// //   @override
// //   void dispose() {
// //     _pageController.dispose();
// //     _pulseController.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       body: Stack(
// //         children: [
// //           PageView.builder(
// //             controller: _pageController,
// //             itemCount: deities.length,
// //             onPageChanged: (index) {
// //               setState(() {
// //                 currentIndex = index;
// //               });
// //             },
// //             itemBuilder: (context, index) {
// //               final deity = deities[index];
// //               return Padding(
// //                 padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
// //                 child: Card(
// //                   elevation: 8,
// //                   shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(20)),
// //                   clipBehavior: Clip.hardEdge,
// //                   child: Stack(
// //                     fit: StackFit.expand,
// //                     children: [
// //                       Image.network(
// //                         deity['image']!,
// //                         fit: BoxFit.fill,
// //                         width: MediaQuery.of(context).size.width,
// //                       ),
// //                       Container(
// //                         alignment: Alignment.bottomCenter,
// //                         padding: EdgeInsets.all(16),
// //                         decoration: BoxDecoration(
// //                           gradient: LinearGradient(
// //                             colors: [
// //                               Colors.transparent,
// //                               Colors.black.withOpacity(0.7)
// //                             ],
// //                             begin: Alignment.topCenter,
// //                             end: Alignment.bottomCenter,
// //                           ),
// //                         ),
// //                         child: Text(
// //                           deity['name']!,
// //                           style: const TextStyle(
// //                               fontSize: 24,
// //                               color: Colors.white,
// //                               fontWeight: FontWeight.bold),
// //                         ),
// //                       )
// //                     ],
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //
// //           // Horizontal CircleAvatar list
// //           Positioned(
// //             top: 70,
// //             left: 0,
// //             right: 0,
// //             child: Align(
// //               child: SizedBox(
// //                 height: 80,
// //                 child: ListView.builder(
// //                   shrinkWrap: true,
// //                   scrollDirection: Axis.horizontal,
// //                   padding: EdgeInsets.symmetric(horizontal: 16),
// //                   itemCount: deities.length,
// //                   itemBuilder: (context, index) {
// //                     final deity = deities[index];
// //                     return GestureDetector(
// //                       onTap: () {
// //                         _pageController.animateToPage(index,
// //                             duration: Duration(milliseconds: 400),
// //                             curve: Curves.easeInOut);
// //                         setState(() {
// //                           hasTappedAvatar = true;
// //                         });
// //                       },
// //                       child: Container(
// //                         margin: EdgeInsets.symmetric(horizontal: 10),
// //                         child: CircleAvatar(
// //                           radius: 30,
// //                           backgroundImage: NetworkImage(deity['image']!),
// //                         ),
// //                       ),
// //                     );
// //                   },
// //                 ),
// //               ),
// //             ),
// //           ),
// //
// //           // Tooltip 0: Tap on God avatar
// //           if (hasSwipedLeft && hasSwipedLeft)
// //             Positioned(
// //               // top: 160,
// //               // left: MediaQuery.of(context).size.width / 2 - 120,
// //               child: GestureDetector(
// //                 onTap: () {
// //                   setState(() {
// //                     hasTappedAvatar = true;
// //                   });
// //                 },
// //                 child: TooltipCard(
// //                   isThired: true,
// //                   message: "Tap on the God in center\n to Replace it",
// //                   onSwiped: (_) {},
// //                 ),
// //               ),
// //             ),
// //
// //           // Tooltip 1: swipe right
// //           if (!hasTappedAvatar && !hasSwipedRight)
// //             Positioned(
// //               bottom: 120,
// //               right: 30,
// //               child: ScaleTransition(
// //                 scale: _pulseAnimation,
// //                 child: Transform.rotate(
// //                   angle: 0.1,
// //                   child: TooltipCard(
// //                     message: "Swipe Right to see\nprevious God",
// //                     onSwiped: (direction) {
// //                       if (direction == SwipeDirection.right) {
// //                         setState(() {
// //                           hasSwipedRight = true;
// //                         });
// //                       }
// //                     },
// //                   ),
// //                 ),
// //               ),
// //             ),
// //
// //           // Tooltip 2: swipe left
// //           if (!hasTappedAvatar && hasSwipedRight && !hasSwipedLeft)
// //             Positioned(
// //               bottom: 120,
// //               left: 30,
// //               child: ScaleTransition(
// //                 scale: _pulseAnimation,
// //                 child: TooltipCard(
// //                   message: "Swipe Left to see\nnext God",
// //                   onSwiped: (direction) {
// //                     if (direction == SwipeDirection.left) {
// //                       setState(() {
// //                         hasSwipedLeft = true;
// //                       });
// //                     }
// //                   },
// //                 ),
// //               ),
// //             ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// //
// // enum SwipeDirection { left, right }
// //
// // class TooltipCard extends StatefulWidget {
// //   final String message;
// //   final bool? isThired;
// //   final void Function(SwipeDirection direction) onSwiped;
// //
// //   const TooltipCard(
// //       {required this.message, required this.onSwiped, this.isThired = false});
// //
// //   @override
// //   State<TooltipCard> createState() => _TooltipCardState();
// // }
// //
// // class _TooltipCardState extends State<TooltipCard>
// //     with TickerProviderStateMixin {
// //   late AnimationController _pulseController;
// //   late Animation<double> _pulseAnimation;
// //   double dragStartX = 0;
// //
// //   void _handleDragStart(DragStartDetails details) {
// //     dragStartX = details.globalPosition.dx;
// //   }
// //
// //   void _handleDragEnd(DragEndDetails details) {
// //     dragStartX = 0;
// //   }
// //
// //   void _handleDragUpdate(DragUpdateDetails details) {
// //     double delta = details.globalPosition.dx - dragStartX;
// //
// //     if (delta > 80) {
// //       widget.onSwiped(SwipeDirection.right);
// //     } else if (delta < -80) {
// //       widget.onSwiped(SwipeDirection.left);
// //     }
// //   }
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     // _pageController = PageController(viewportFraction: 0.85);
// //
// //     _pulseController = AnimationController(
// //       vsync: this,
// //       duration: Duration(milliseconds: 800),
// //     )..repeat(reverse: true);
// //
// //     _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
// //       CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
// //     );
// //   }
// //
// //   @override
// //   void dispose() {
// //     _pulseController.dispose();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return GestureDetector(
// //       onHorizontalDragStart: _handleDragStart,
// //       onHorizontalDragUpdate: _handleDragUpdate,
// //       onHorizontalDragEnd: _handleDragEnd,
// //       child: Material(
// //         color: Colors.transparent,
// //         elevation: 6,
// //         child: Container(
// //           // height:
// //           // widget.isThired!
// //           //     ? MediaQuery.of(context).size.height
// //           //     : MediaQuery.of(context).size.height - 100,
// //           width: 540,
// //           height: widget.isThired! ? MediaQuery.of(context).size.height : 500,
// //           // padding: EdgeInsets.all(16),
// //           decoration: BoxDecoration(
// //             color: Colors.black.withOpacity(0.85),
// //             borderRadius: BorderRadius.circular(20),
// //           ),
// //           child: widget.isThired!
// //               ? Container(
// //             height: MediaQuery.of(context).size.height,
// //             width: MediaQuery.of(context).size.width,
// //             decoration: BoxDecoration(
// //                 image: DecorationImage(
// //                     image: AssetImage(AssetsPath.tutorial3),
// //                     fit: BoxFit.fill)),
// //             child: Column(
// //               mainAxisAlignment: MainAxisAlignment.start,
// //               children: [
// //                 30.hGap,
// //                 Lottie.asset(GifPath.tap, height: 170, width: 170),
// //                 SizedBox(height: 8),
// //                 Text(
// //                   widget.message,
// //                   textAlign: TextAlign.center,
// //                   style: TextStyle(color: Colors.white, fontSize: 16),
// //                 ),
// //               ],
// //             ),
// //           )
// //               : Container(
// //             decoration: const BoxDecoration(
// //                 color: Colors.transparent,
// //                 image: DecorationImage(
// //                     image: AssetImage("assets/images/right_swipe.png",),fit: BoxFit.fill)),
// //             child: Column(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Icon(Icons.swipe, color: Colors.white, size: 36),
// //                 SizedBox(height: 8),
// //                 Text(
// //                   widget.message,
// //                   textAlign: TextAlign.center,
// //                   style: TextStyle(color: Colors.white, fontSize: 16),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'dart:ui';
// import 'package:showcaseview/showcaseview.dart';
//
// class MyTempleBottomBar extends StatefulWidget {
//   @override
//   _MyTempleBottomBarState createState() => _MyTempleBottomBarState();
// }
//
// final GlobalKey _shankKey = GlobalKey();
// final GlobalKey _aartiKey = GlobalKey();
// final GlobalKey _flowerKey = GlobalKey();
// final GlobalKey _bellKey = GlobalKey();
//
// bool _showcaseStarted = false;
//
// @override
// void didChangeDependencies() {
//   super.didChangeDependencies();
//   if (!_showcaseStarted) {
//     _showcaseStarted = true;
//     Future.delayed(Duration(milliseconds: 200), () {
//       ShowCaseWidget.of(context).startShowCase([
//         _shankKey,
//         _aartiKey,
//         _flowerKey,
//         _bellKey,
//       ]);
//     });
//   }
// }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return ShowCaseWidget(
//       builder: (BuildContext context) {
//         return Container(
//           height: 100,
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [
//                 Colors.grey,
//                 Colors.black87,
//               ],
//             ),
//           ),
//           child: ClipRRect(
//             child: BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 10, sigmaY: 1),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Showcase(
//                       key: _shankKey,
//                       title: 'Tap on this to play Shankh',
//                       disposeOnTap: true,
//                       onTargetClick: () {
//                         // Optional: play sound
//                         //_playerService.playTune(TunePath.shankSound);
//                       },
//                       description: '',
//                       child: Container(
//                         height: 60,
//                         width: 60,
//                         color: Colors.red,
//                       )),
//                   Showcase(
//                       key: _aartiKey,
//                       title: 'Tap on this to do Aarti',
//                       disposeOnTap: true,
//                       onTargetClick: () {
//                         //_artiController.reset();
//                         //_artiController.forward();
//                       },
//                       description: '',
//                       child: Container(
//                         height: 60,
//                         width: 60,
//                         color: Colors.red,
//                       )),
//                   Showcase(
//                       key: _flowerKey,
//                       title: 'Tap on this to offer flowers',
//                       disposeOnTap: true,
//                       onTargetClick: () {
//                         //_showFlowerBottomSheet(context);
//                       },
//                       description: '',
//                       child: Container(
//                         height: 60,
//                         width: 60,
//                         color: Colors.red,
//                       )),
//                   Showcase(
//                       key: _bellKey,
//                       title: 'Tap on this to play the bell',
//                       disposeOnTap: true,
//                       onTargetClick: () {
//                         //_bellController.reset();
//                         //_bellController.forward();
//                         //_playerService.playTune(TunePath.bellSound);
//                       },
//                       description: '',
//                       child: Container(
//                         height: 60,
//                         width: 60,
//                         color: Colors.red,
//                       )),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

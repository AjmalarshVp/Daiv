import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SwipeTutorialPage extends StatefulWidget {
  final VoidCallback onSwipeUpCompleted;

  const SwipeTutorialPage({Key? key, required this.onSwipeUpCompleted})
      : super(key: key);

  @override
  _SwipeTutorialPageState createState() => _SwipeTutorialPageState();
}

class _SwipeTutorialPageState extends State<SwipeTutorialPage>
    with TickerProviderStateMixin {
  late PageController _pageController;
  int currentIndex = 0;

  bool hasSwipedRight = false;
  bool hasSwipedLeft = false;
  bool hasTappedAvatar = false;
  bool isSwipeUp = false;
  bool isSwipeDown = false;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (hasSwipedLeft && hasSwipedLeft && !isSwipeUp)
          Positioned(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  hasTappedAvatar = true;
                });
              },
              child: TooltipCard(
                isThired: true,
                message: hasTappedAvatar
                    ? "Swipe the carousel to \n change the God in the \n screen"
                    : "Tap on the God in center\n to Replace it",
                onSwiped: !hasTappedAvatar
                    ? (v) {}
                    : (di) {
                        if (di == SwipeDirection.left) {
                          setState(() {
                            isSwipeUp = true;
                          });
                        }
                      },
                isLeft: false,
                tappedAvtar: hasTappedAvatar,
              ),
            ),
          ),

        // Tooltip 1: swipe right
        if (!hasTappedAvatar && !hasSwipedRight)
          Positioned(
            bottom: 120,
            right: -30,
            child: Transform.rotate(
              angle: 0.1,
              child: TooltipCard(
                isLeft: false,
                message: "Swipe Right to see\nprevious God",
                onSwiped: (direction) {
                  if (direction == SwipeDirection.right) {
                    setState(() {
                      hasSwipedRight = true;
                    });
                  }
                },
              ),
            ),
          ),

        // Tooltip 2: swipe left
        if (!hasTappedAvatar && hasSwipedRight && !hasSwipedLeft)
          Positioned(
              bottom: 120,
              left: -30,
              child: Transform.rotate(
                angle: -0.1,
                child: TooltipCard(
                  isLeft: true,
                  message: "Swipe Left to see\nnext God",
                  onSwiped: (direction) {
                    if (direction == SwipeDirection.left) {
                      setState(() {
                        hasSwipedLeft = true;
                      });
                    }
                  },
                ),
              )),

        if (hasTappedAvatar && hasSwipedRight && !hasSwipedLeft)
          Positioned(
              bottom: 120,
              left: -30,
              child: Transform.rotate(
                angle: -0.1,
                child: TooltipCard(
                  isLeft: true,
                  message: "Swipe Left to see\nnext God",
                  onSwiped: (direction) {
                    if (direction == SwipeDirection.left) {
                      setState(() {
                        hasSwipedLeft = true;
                      });
                    }
                  },
                ),
              )),

        if (isSwipeUp && !isSwipeDown)
          Positioned(
              child: TooltipCard(
            isSwipeUp: true,
            isLeft: false,
            isThired: true,
            message: isSwipeDown ? "SwipeUp" : "Swipe Up",
            onSwiped: (direction) {
              if (direction == SwipeDirection.up) {
                setState(() {
                  isSwipeDown = true;
                });
              }
            },
          )),
        if (isSwipeUp && isSwipeDown)
          TooltipCard(
            isSwipeUp: true,
            isLeft: false,
            isThired: true,
            message: "Swipe Down",
            onSwiped: (direction) {
              if (direction == SwipeDirection.down) {
                widget.onSwipeUpCompleted();
                setState(() {});
              }
            },
          ),
      ],
    );
  }
}

enum SwipeDirection {
  left,
  right,
  up,
  down,
}

class TooltipCard extends StatefulWidget {
  final String message;
  final bool? isThired;
  final bool isLeft;
  final bool tappedAvtar;
  final void Function(SwipeDirection direction) onSwiped;
  final bool isSwipeUp;
  final bool isSwipeDpwn;

  const TooltipCard(
      {required this.message,
      required this.onSwiped,
      this.isThired = false,
      this.tappedAvtar = false,
      this.isSwipeUp = false,
      this.isSwipeDpwn = false,
      required this.isLeft});

  @override
  State<TooltipCard> createState() => _TooltipCardState();
}

class _TooltipCardState extends State<TooltipCard>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  double dragStartX = 0;
  double dragStartY = 0;

  void _handleDragStart(DragStartDetails details) {
    dragStartX = details.globalPosition.dx;
    dragStartY = details.globalPosition.dy;
  }

  void _handleDragEnd(DragEndDetails details) {
    dragStartX = 0;
    dragStartY = 0;
  }

  // void _handleDragUpdate(DragUpdateDetails details) {
  //   double delta = details.globalPosition.dx - dragStartX;
  //   double deltaY = details.globalPosition.dy - dragStartY;
  //
  //
  //   if (delta > 80) {
  //     widget.onSwiped(SwipeDirection.right);
  //   } else if (delta < -80) {
  //     widget.onSwiped(SwipeDirection.left);
  //   }
  // }

  void _handleDragUpdate(DragUpdateDetails details) {
    double deltaX = details.globalPosition.dx - dragStartX;
    double deltaY = details.globalPosition.dy - dragStartY;

    // Prioritize the dominant direction
    if (deltaX.abs() > deltaY.abs()) {
      // Horizontal swipe
      if (deltaX > 80) {
        widget.onSwiped(SwipeDirection.right);
      } else if (deltaX < -80) {
        widget.onSwiped(SwipeDirection.left);
      }
    } else {
      // Vertical swipe
      if (deltaY > 80) {
        widget.onSwiped(SwipeDirection.down);
      } else if (deltaY < -80) {
        widget.onSwiped(SwipeDirection.up);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    // _pageController = PageController(viewportFraction: 0.85);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragStart: _handleDragStart,
      onHorizontalDragUpdate: _handleDragUpdate,
      onHorizontalDragEnd: _handleDragEnd,
      child: Material(
        color: Colors.transparent,
        elevation: 6,
        child: Container(
          // height:
          // widget.isThired!
          //     ? MediaQuery.of(context).size.height
          //     : MediaQuery.of(context).size.height - 100,
          width: widget.isThired!
              ? MediaQuery.of(context).size.width
              : MediaQuery.of(context).size.width / 1.2,
          height: widget.isThired!
              ? MediaQuery.of(context).size.height
              : MediaQuery.of(context).size.height / 1.5,
          // padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.85),
            borderRadius: BorderRadius.circular(20),
          ),
          child: widget.isThired!
              ? Container(
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(widget.isSwipeUp
                              ? "assets/images/My_temple_hanuman.png"
                              : AssetsPath.tutorial3),
                          // image: AssetImage(),
                          fit: BoxFit.fill)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      widget.tappedAvtar ? 110.hGap : 30.hGap,
                      Lottie.asset(
                          widget.isSwipeDpwn
                              ? GifPath.swipeLeft
                              : widget.isSwipeUp
                                  ? GifPath.swipeUp
                                  : widget.tappedAvtar
                                      ? GifPath.swipeLeft
                                      : GifPath.tap,
                          height: widget.tappedAvtar ? 120 : 170,
                          width: widget.tappedAvtar ? 150 : 170),
                      const SizedBox(height: 8),
                      Text(
                        widget.message,
                        textAlign: TextAlign.center,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                )
              : Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: const Color(0xff46494B),
                      image: const DecorationImage(
                          image: AssetImage(
                            "assets/images/Post_card1.png",
                          ),
                          fit: BoxFit.fill)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Lottie.asset(
                          widget.isLeft
                              ? GifPath.swipeLeft
                              : GifPath.swipeRight,
                          height: 100),
                      const SizedBox(height: 8),
                      Text(
                        widget.message,
                        textAlign: TextAlign.center,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

// class SwipeTutorialPage extends StatefulWidget {
//   final VoidCallback onSwipeUpCompleted;
//
//   const SwipeTutorialPage({Key? key, required this.onSwipeUpCompleted})
//       : super(key: key);
//
//   @override
//   State<SwipeTutorialPage> createState() => _SwipeTutorialPageState();
// }
//
// class _SwipeTutorialPageState extends State<SwipeTutorialPage> {
//   int _currentIndex = 0;
//
//   final List<String> _cardImages = [
//     AssetsPath.tutorial3,
//     AssetsPath.tutorial3,
//     AssetsPath.tutorial3
//   ];
//
//   Offset _startSwipeOffset = Offset.zero;
//
//   void _onSwipe(DragUpdateDetails details) {
//     final dx = details.delta.dx;
//     final dy = details.delta.dy;
//
//     if (dx.abs() > dy.abs()) {
//       // Horizontal swipe
//       if (dx > 10 && _currentIndex > 0) {
//         setState(() => _currentIndex--); // Swipe right
//       } else if (dx < -10 && _currentIndex < _cardImages.length - 1) {
//         setState(() => _currentIndex++); // Swipe left
//       }
//     } else {
//       // Vertical swipe
//       if (dy < -10) {
//         // Swipe up
//         widget.onSwipeUpCompleted();
//       } else if (dy > 10) {
//         // Swipe down
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Swiped Down")),
//         );
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onPanUpdate: _onSwipe,
//       child: Center(
//         child: AnimatedSwitcher(
//           duration: const Duration(milliseconds: 400),
//           transitionBuilder: (Widget child, Animation<double> animation) {
//             return ScaleTransition(scale: animation, child: child);
//             // Try SlideTransition for slide effect
//             // return SlideTransition(
//             //   position: Tween<Offset>(
//             //     begin: const Offset(1.0, 0.0),
//             //     end: Offset.zero,
//             //   ).animate(animation),
//             //   child: child,
//             // );
//           },
//           child: _buildCard(_cardImages[_currentIndex], _currentIndex),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCard(String imagePath, int key) {
//     return Container(
//       key: ValueKey(key),
//       width: 300,
//       height: 400,
//       margin: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         image: DecorationImage(
//           image: AssetImage(imagePath),
//           fit: BoxFit.cover,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//     );
//   }
// }

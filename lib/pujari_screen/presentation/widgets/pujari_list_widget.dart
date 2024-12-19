import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../utils/common_widgets/common_border_widget.dart';
import '../../../utils/constants/routes_name.dart';

class PujariListWidget extends StatefulWidget {

  final String firstImage;
  final String secondImage;
  final String firstButtonLabel;
  final String secondButtonLabel;

  PujariListWidget({
    super.key,
    required this.firstImage,
    required this.secondImage,
    required this.firstButtonLabel,
    required this.secondButtonLabel,
  });

  @override
  _PujariListWidgetState createState() => _PujariListWidgetState();
}

class _PujariListWidgetState extends State<PujariListWidget> {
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomPaint(
                      painter: GradientBorderPainter(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 190,
                          width: 150,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(widget.firstImage),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distribute space
                            children: [
                              Expanded(child: Container()),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8.0), // Button padding
                                child: ElevatedButton(
                                  onPressed: () {
                                    print("${widget.firstButtonLabel} pressed");
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 34, // Drop shadow
                                    shadowColor: Colors.black.withOpacity(0.5),
                                  ),
                                  child: Text(
                                    widget.firstButtonLabel,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
              SizedBox(width: 10),
              // Second image and button
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomPaint(
                      painter: GradientBorderPainter(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 190,
                          width: 150,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(widget.secondImage),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distribute space
                            children: [
                              Expanded(child: Container()), // Empty container to push the button down
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8.0), // Button padding
                                child: ElevatedButton(
                                  onPressed: () {
                                    print("${widget.firstButtonLabel} pressed");
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white, // Button background color
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12), // Border radius of 12px
                                    ),
                                    elevation: 34, // Drop shadow
                                    shadowColor: Colors.black.withOpacity(0.5), // Shadow color with opacity
                                  ),
                                  child: Text(
                                    widget.firstButtonLabel,
                                    style: TextStyle(
                                      color: Colors.black, // Text color black
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),

                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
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

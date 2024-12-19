import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../utils/common_widgets/common_border_widget.dart';
import '../arguments/puja_details_args.dart';
import '../screens/pujari_details_screen.dart';

class PujariListWidget extends StatefulWidget {
  final String firstImage;
  final String firstButtonLabel;

  PujariListWidget({
    super.key,
    required this.firstImage,
    required this.firstButtonLabel,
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  context.push(Routes.PujaDetailScreen,
                    extra: PoojadetailArgs(
                      pujaType: widget.firstButtonLabel,
                      imagePath:widget.firstImage// Pass the button label
                    ),
                  );
                },
                child: CustomPaint(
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
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Container()),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16.0),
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
              ),

              SizedBox(height: 10),
            ],
          ),
        ],
      ),
    );
  }
}

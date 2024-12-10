import 'dart:ui';
import 'package:flutter/material.dart';

class AsymmetricGlassEffect extends StatelessWidget {
  const AsymmetricGlassEffect({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image
        ClipPath(
          clipper: AsymmetricCurveClipper(),
          child: Image.network(
            "https://media.istockphoto.com/id/508628776/photo/sunset-over-kandariya-mahadeva-temple.jpg?s=612x612&w=0&k=20&c=YOpVZmLiY4ccl_aoWRJhfqLpNEDgjyOGuTAKbobCO-U=",
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        // Glass Effect
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: RotatedBox(
            quarterTurns: 90,
            child: ClipPath(
              clipper: AsymmetricCurveClipper(),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.3),
                        Colors.white.withOpacity(0.1),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        // Text and Icons
        const Positioned(
          bottom: 20,
          left: 16,
          right: 16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left-side content
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Uploaded on 24/10/2024',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              // Right-side icons
              Row(
                children: [
                  Row(
                    children: [
                      Icon(Icons.emoji_emotions_outlined,
                          color: Colors.white, size: 18),
                      SizedBox(width: 4),
                      Text(
                        '12k',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 16),
                  Icon(Icons.share_outlined, color: Colors.white, size: 18),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class AsymmetricCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height); // Start bottom-left
    path.quadraticBezierTo(
      size.width * 0.3, // Flipped control point X
      size.height - 60, // Control point Y
      size.width * 0.7, // Flipped endpoint X
      size.height - 30, // Endpoint Y
    );
    path.quadraticBezierTo(
      size.width * 0.9, // Flipped control point X
      size.height, // Control point Y
      size.width, // Endpoint X
      size.height - 50, // Endpoint Y
    );
    path.lineTo(size.width, 0); // Line to top-right
    path.lineTo(0, 0); // Line to top-left
    path.close(); // Close the path
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

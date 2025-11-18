
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomSnackBar {
  CustomSnackBar({
    required this.context,
    required this.message,
  });

  final BuildContext context;
  final String message;

  Future<void> showSuccess() async {
    _showSnackBar(
      icon: Icons.check_circle_outline_rounded,
      iconColor: Colors.greenAccent,
    );
  }

  void showWarning() {
    _showSnackBar(
      icon: Icons.warning_amber_rounded,
      iconColor: Colors.amberAccent,
    );
  }

  void showError() {
    _showSnackBar(
      icon: Icons.cancel_outlined,
      iconColor: Colors.redAccent,
    );
  }

  void _showSnackBar({
    required IconData icon,
    required Color iconColor,
  }) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        elevation: 8,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
        backgroundColor: const Color(0xffFFFFFF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        duration: const Duration(milliseconds: 2500),
        content: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 24),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: GoogleFonts.redHatDisplay().fontFamily,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CustomSnackBar {
  CustomSnackBar({required this.context, required this.message});

  final BuildContext context;
  final String message;

  ScaffoldMessengerState get _messenger =>
      ScaffoldMessenger.maybeOf(context) ??
          ScaffoldMessenger.of(
            Navigator.of(context, rootNavigator: true).context,
          );

  void showSuccess() {
    _messenger.removeCurrentSnackBar();
    _messenger.showSnackBar(
      _buildSnackBar(
        message: message,
        icon: Icons.check_circle_outline_sharp,
        color: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void showWarning() {
    _messenger.showSnackBar(
      _buildSnackBar(
        message: message,
        icon: Icons.warning_rounded,
        color: Colors.brown,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void showError() {
    _messenger.showSnackBar(
      _buildSnackBar(
        message: message,
        icon: Icons.cancel_outlined,
        color: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  SnackBar _buildSnackBar({
    required String message,
    required IconData icon,
    required Color color,
    required Duration duration,
  }) {
    return SnackBar(
      content: IntrinsicHeight(
        child: Row(
          children: [
            Container(width: 8, color: color),
            const SizedBox(width: 10),
            Icon(icon, color: color),
            const SizedBox(width: 10),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  message,
                  style: const TextStyle(color: Colors.black),
                  textAlign: TextAlign.start,
                ),
              ),
            ),
            const SizedBox(width: 10),
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 0),
      backgroundColor: Colors.white,
      behavior: SnackBarBehavior.floating,
      duration: duration,
    );
  }
}

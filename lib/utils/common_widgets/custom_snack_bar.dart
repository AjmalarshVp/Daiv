import 'package:flutter/material.dart';

class CustomSnackBar {
  CustomSnackBar({required this.context, required this.message});

  final BuildContext context;
  final String message;

  void showSuccess() {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 8,
                color: Colors.green,
              ),
              const SizedBox(
                width: 10,
              ),
              const Icon(
                Icons.check_circle_outline_sharp,
                color: Colors.green,
              ),
              const SizedBox(
                width: 10,
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  child: Text(
                    message,
                    style: const TextStyle(color: Colors.black),
                    textAlign: TextAlign.start,
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
            ],
          ),
        ),
        padding: const EdgeInsets.only(left: 0, right: 0),
        backgroundColor: Colors.white,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void showWarning() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 8,
                color: Colors.brown,
              ),
              const SizedBox(
                width: 10,
              ),
              const Icon(
                Icons.warning_rounded,
                color: Colors.brown,
              ),
              const SizedBox(
                width: 10,
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  child: Text(
                    message,
                    style: const TextStyle(color: Colors.brown),
                    textAlign: TextAlign.start,
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
            ],
          ),
        ),
        padding: const EdgeInsets.only(left: 0, right: 0),
        backgroundColor: Colors.white,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void showError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 8,
                color: Colors.red,
              ),
              const SizedBox(
                width: 10,
              ),
              const Icon(
                Icons.cancel_outlined,
                color: Colors.red,
              ),
              const SizedBox(
                width: 10,
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  child: Text(
                    message,
                    style: const TextStyle(
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
            ],
          ),
        ),
        padding: const EdgeInsets.only(left: 0, right: 0),
        backgroundColor: Colors.white,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CustomProgressDialog {
  static show(BuildContext context, String message) {
    return showDialog<void>(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          content: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Row(
              children: [
                SizedBox(
                  height: 27,
                  width: 27,
                  child: CircularProgressIndicator(
                    color: Theme.of(context).primaryColor,
                    backgroundColor: Colors.grey,
                    strokeWidth: 2,
                  ),
                ),
                const SizedBox(width: 35),
                Flexible(
                  child: Text(
                    message,
                    style: const TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w600),
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  static dismiss(BuildContext context) {
    Navigator.of(context).pop();
  }
}

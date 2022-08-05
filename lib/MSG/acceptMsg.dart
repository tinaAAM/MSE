import 'package:flutter/material.dart';

class acceptMsg {
  BuildContext context;

  acceptMsg(this.context);
  void snackBarWithCallback(String content, VoidCallback callback) {
    final controller = ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(content),
        backgroundColor: Colors.green,
      ),
    );
    controller.closed.whenComplete(callback);
  }
}

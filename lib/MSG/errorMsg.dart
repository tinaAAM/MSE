import 'package:flutter/material.dart';

class ErroMsg {
  BuildContext context;

  ErroMsg(this.context);
  void snackBarWithCallback(String content, VoidCallback callback) {
    final controller = ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(content),
        backgroundColor: Colors.black,
      ),
    );
    controller.closed.whenComplete(callback);
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mse/Dash.dart';

class closeDart {
  //DateTime? backButtonPressTime;
  BuildContext context;
  closeDart(this.context);
  Future<bool> onBackPressed() async {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => Dash()));
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    //we need to return a future
    return Future.value(false);
  }
}

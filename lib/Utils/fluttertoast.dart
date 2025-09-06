import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void FlutterMessage(String string) {
  Fluttertoast.showToast(
      msg: string,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.lightBlueAccent,
      textColor: Colors.white,
      fontSize: 16.0
  );
}
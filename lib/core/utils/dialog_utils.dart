import 'package:flutter/material.dart';

class DialogUtils {
  static showLoading({required BuildContext context,}){
    showDialog(
        context: context,
        builder: (context){
          return Center(child: CircularProgressIndicator());
        });

  }
}

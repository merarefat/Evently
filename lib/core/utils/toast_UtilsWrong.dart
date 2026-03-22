import 'package:evently/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class ToastUtilswrong {
  static  showWrong(String text,BuildContext context){
    toastification.show(
      type: ToastificationType.error,
      style: ToastificationStyle.flatColored,
      title: Text(text),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 4),
      animationBuilder: (context, animation, alignment, child) {
        return ScaleTransition(scale: animation, child: child);
      },
      icon: Icon(Icons.error_outline),
      boxShadow: lowModeShadow,
      closeButton: ToastCloseButton(showType: CloseButtonShowType.none),
      applyBlurEffect: true,
    );
  }
}
import 'package:evently/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:toastification/toastification.dart';
class ToastUtils {
 static showSucces(BuildContext  context, String text){
    toastification.show(
      type: ToastificationType.success,
      style: ToastificationStyle.fillColored,
      title: Text(text),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 4),
      animationBuilder: (context, animation, alignment, child) {
        return ScaleTransition(scale: animation, child: child);
      },
      icon:  Icon(Iconsax.tick_circle_bold),
      boxShadow: lowModeShadow,
      closeButton: ToastCloseButton(showType: CloseButtonShowType.none),
      applyBlurEffect: true,
    );
  }
}
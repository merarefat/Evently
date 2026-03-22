import 'package:evently/core/AppColor.dart';
import 'package:flutter/material.dart';

class CustomeButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget? icon;
  final Widget? label;
  final  Color? backgroundColor;
  const CustomeButton({
    super.key,
    this.onPressed,
    this.icon,
    this.label,
    this.backgroundColor
 });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style:  ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? Theme.of(context).colorScheme.primary ,

      ),
        onPressed: onPressed,
      icon: icon,
      label:label?? Text(""),
    );
  }
}

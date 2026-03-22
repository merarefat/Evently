
import 'package:flutter/material.dart';

import '../core/AppColor.dart';

Widget buildConfigRow(BuildContext context, {
  required String title,
  String? leftLabel,
  String? rightLabel,
  IconData? leftIcon,
  IconData? rightIcon,
  required bool isSelectedLeft,
  required VoidCallback onTapLeft,
  required VoidCallback onTapRight,
}) {
  final theme =Theme.of(context);
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title, style: theme.textTheme.titleMedium),
      Container(
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: AppColor.primaryLigth),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: onTapLeft,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelectedLeft ? AppColor.primaryLigth : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: leftLabel != null
                    ? Text(leftLabel, style: TextStyle(color: isSelectedLeft ? Colors.white : theme.colorScheme.primary))
                    : Icon(leftIcon, color: isSelectedLeft ? Colors.white : theme.colorScheme.primary),
              ),
            ),
            GestureDetector(
              onTap: onTapRight,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: !isSelectedLeft ? theme.colorScheme.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: rightLabel != null
                    ? Text(rightLabel, style: TextStyle(color: !isSelectedLeft ? Colors.white : theme.colorScheme.primary))
                    : Icon(rightIcon, color: !isSelectedLeft ? Colors.white : theme.colorScheme.primary),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

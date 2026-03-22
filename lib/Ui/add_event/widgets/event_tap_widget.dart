
import 'package:evently/Model/event-type.dart';
import 'package:evently/core/AppColor.dart';
import 'package:flutter/material.dart';

class EventTapWidget extends StatelessWidget {
  final bool isSlected;
  EventType eventType;
  EventTapWidget({
    super.key,
    required this.eventType,
  this.isSlected= false
  });

  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context);
    final isDark =theme.brightness ==Brightness.dark;
    return Container(
      padding: EdgeInsets.all(11),
      decoration: BoxDecoration(
        border: Border.all(
          color: theme.colorScheme.outline,
          width: 1,

        ),
        color:isSlected? theme.colorScheme.primary:theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12)
      ),
      child: Row(
        spacing: 13,
        children: [
           Icon(eventType.icon,
           color:isSlected? AppColor.white:theme.colorScheme.primary   ,),
          Text(eventType.name,style:theme.textTheme.bodyLarge!.copyWith(
            color:isSlected? AppColor.white:theme.colorScheme.onSurface
          ),
          )
        ],
      ),
    );
  }
}

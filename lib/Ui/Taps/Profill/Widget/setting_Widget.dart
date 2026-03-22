

import 'package:evently/core/App_Theme.dart';
import 'package:flutter/material.dart';

class SettingWidget extends StatelessWidget {
  final String  Title;
  final Widget ActionIcon;
   SettingWidget({super.key,required this.Title, required this.ActionIcon });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context)!.colorScheme.surface
      , borderRadius: BorderRadius.circular(12)
      ),
      child: Row(
        children: [
          Text(Title,
            style: Theme.of(context).textTheme.titleMedium,),
          Spacer(),
          Transform.scale(
            scale: .7,
            child: ActionIcon,
          )        ],
      ),
    );
  }
}

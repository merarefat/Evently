
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/core/App_Text_Style.dart';
import 'package:flutter/material.dart';

import '../gen_l10n/app_localizations.dart';


class LanguageSwitcher extends StatefulWidget {
  const LanguageSwitcher({super.key});

  @override
  State<LanguageSwitcher> createState() => _LanguageSwitcherState();
}

class _LanguageSwitcherState extends State<LanguageSwitcher> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(AppLocalizations.of(context)!.language,style: AppTextStyle.Blue18,),
        // AnimatedToggleSwitch<int>.rolling(
        //     current: value,
        //     values: [0, 1, 2, 3],
        //     onChanged: (i) => setState(() => value = i),
        //     iconBuilder: iconBuilder,
        //     // iconList: [...], you can use iconBuilder, customIconBuilder or iconList
        //     style: ToggleStyle(...), // optional style settings
        //     ... // many more parameters available
        // )
      ],
    );
  }
}

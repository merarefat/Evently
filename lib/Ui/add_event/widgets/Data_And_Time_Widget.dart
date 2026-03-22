import 'package:evently/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class DataAndTimeWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final String chooseText;
  final VoidCallback onTap ;
  const DataAndTimeWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.chooseText,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context);
    return Row(
      children: [
        Icon(icon,color: theme.colorScheme.primary,),
        SizedBox(width: 10,),
        Text(
          label ,
          style: theme.textTheme.titleMedium,
        ),
        Spacer(),
        TextButton(onPressed: onTap,
            child: Text(chooseText, ))
      ],
    ) ;
  }

}

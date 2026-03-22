import 'package:evently/Screen/OnBoarding/widget/onboarding_Tap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
class OnboardingItem extends StatelessWidget {
  final OnboardingModel model;
  const OnboardingItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Expanded(
          flex: 4,
          child: Center(
            child: SvgPicture.asset(model.image, fit: BoxFit.contain),
          ),
        ),

        const SizedBox(height: 20),

        Text(
          model.title,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          model.description,
          style: theme.textTheme.bodyMedium

        ),

      ],
    );
  }
}
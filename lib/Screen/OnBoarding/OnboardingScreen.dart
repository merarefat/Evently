import 'package:evently/Screen/OnBoarding/widget/onboarding_Tap.dart';
import 'package:evently/core/AppRoute.dart';
import 'package:flutter/material.dart';
import '../../core/AppColor.dart';
import '../../gen_l10n/app_localizations.dart';
import '../../generated/assets.dart';
import 'widget/OnboardingItem.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final local = AppLocalizations.of(context)!;

    final List<OnboardingModel> pages = [
      OnboardingModel(
        image: Assets.svgsHotTrending,
        title: local.personalizeYourExperience,
        description: local.chooseMasage,
        showConfig: true,
      ),
      OnboardingModel(
        image: Assets.svgsBeingCreative,
        title: local.planning_title,
        description: local.planning_description,
      ),
      OnboardingModel(
        image: Assets.svgsBeingCreative1,
        title: local.connect_title,
        description: local.connect_description,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _currentIndex > 0
                      ? IconButton(
                    onPressed: () {
                      _controller.previousPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeInOut);
                    },
                    icon: Icon(Icons.arrow_back_ios_new,
                        color: theme.colorScheme.primary,
                        size: 20),
                  )
                      : const SizedBox(width: 48),
                  Image.asset(Assets.imageLogo, height: 40),

                  _currentIndex < pages.length - 1
                      ? TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoute.LoginScreen);
                    },
                    child:  Text(local.skip, style: TextStyle(fontSize: 16)),
                  )
                      : const SizedBox(width: 48),
                ],
              ),

              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: pages.length,
                  onPageChanged: (index) => setState(() => _currentIndex = index),
                  itemBuilder: (context, index) {
                    return OnboardingItem(model: pages[index]);
                  },
                ),
              ),

              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(pages.length, (index) => buildDot(index)),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentIndex < pages.length - 1) {
                          _controller.nextPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut);
                        } else {
                          Navigator.pushNamed(context, AppRoute.LoginScreen);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        _currentIndex < pages.length - 1
                            ? local.next
                            : local.start,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: _currentIndex == index ? 24 : 8,
      decoration: BoxDecoration(
        color: _currentIndex == index
            ? AppColor.primaryLigth
            : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
import 'package:evently/Widget/Language_Switcher.dart';
import 'package:evently/core/AppColor.dart';
import 'package:evently/core/AppRoute.dart';
import 'package:evently/core/App_Text_Style.dart';
import 'package:evently/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../Ui/auth/widght/custome_Button.dart';
import '../gen_l10n/app_localizations.dart';
import '../providers/lang_Provider.dart';
import '../providers/theme_providers.dart';
import 'OnBoarding/OnboardingScreen.dart';
import 'buildConfigRow.dart';

class SetUpScreen extends StatelessWidget {
  const SetUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final langProvider = Provider.of<LangProvider>(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(Assets.imageLogo),
                SvgPicture.asset(Assets.svgsLightSetup),
                Text(
                  AppLocalizations.of(context)!.personalizeYourExperience,
                  style: theme.textTheme.titleLarge,
                ),
                Text(
                  AppLocalizations.of(context)!.chooseMasage,
                  style: AppTextStyle.Gray16,
                ),
                buildConfigRow(
                  context,
                  title: AppLocalizations.of(context)!.language,
            
                  leftLabel: "English",
                  rightLabel: "Arabic",
                  isSelectedLeft: langProvider.CurrentLang == "en",
                  onTapLeft: () => langProvider.changeLang("en"),
                  onTapRight: () => langProvider.changeLang("ar"),
                ),
            
            
                buildConfigRow(
                  context,
                  title: AppLocalizations.of(context)!.mode,
                  leftIcon: Icons.wb_sunny_outlined,
                  rightIcon: Icons.nightlight_round_outlined,
                  isSelectedLeft: themeProvider.currentTheme == ThemeMode.light,
                  onTapLeft: () => themeProvider.toggleTheme(ThemeMode.light),
                  onTapRight: () => themeProvider.toggleTheme(ThemeMode.dark),
                ),
                CustomeButton(label: Text(AppLocalizations.of(context)!.start,),
    onPressed: () {
    Navigator.pushNamed(context, AppRoute.routeName);})
              ],
            ),
          ),
        ),
      ),
    );
  }
}

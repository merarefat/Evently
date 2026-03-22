import 'package:evently/core/AppColor.dart';
import 'package:evently/core/AppRoute.dart';
import 'package:evently/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../generated/assets.dart';
import '../providers/theme_providers.dart';

class SplashScreen extends StatefulWidget {

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 10), () {
      Navigator.pushNamed(context, AppRoute.routeSetUp);
    });
  }

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    bool isDark = themeProvider.currentTheme == ThemeMode.dark;

    return Scaffold(

      backgroundColor: isDark ? AppColor.backgroundDark: AppColor.white,
      body: Column(
        children: [
          Spacer(),

          Center(
            child: Image.asset(
              Assets.imageLogo,
              width: MediaQuery.of(context).size.width * 0.7,
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              children: [
                Image.asset(
                  Assets.imageLogoSplach,
                  height: 50,
                ),
                SizedBox(height: 8),
                Text(
                 AppLocalizations.of(context)!.supervised_by,
                  style: Theme.of(context)!.textTheme.headlineSmall

                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
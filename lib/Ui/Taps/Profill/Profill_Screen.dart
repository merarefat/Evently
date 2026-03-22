import 'package:evently/Ui/Taps/Profill/profilePicture.dart';
import 'package:evently/providers/theme_providers.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../gen_l10n/app_localizations.dart';
import '../../../providers/lang_Provider.dart';
import 'Widget/setting_Widget.dart';

class ProfillScreen extends StatelessWidget {
  const ProfillScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final langProvider = Provider.of<LangProvider>(context);
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal:20  ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 22,
        children: [
          Profilepicture(),
          Text("John Safwat",
            style:
            Theme.of(context)!.textTheme.headlineLarge,
            textAlign: TextAlign.center,)
          , Text("johnsafwat.route@gmail.com",
            style:
            Theme.of(context)!.textTheme.bodyMedium,
            textAlign: TextAlign.center,),
          SettingWidget(Title:  AppLocalizations.of(context)!.mode,
            ActionIcon:
            Switch(value: themeProvider.currentTheme == ThemeMode.dark,
                onChanged: (value){
              themeProvider.toggleTheme(
                value ? ThemeMode.dark :ThemeMode.light
              );
                }),),
          SettingWidget(Title: AppLocalizations.of(context)!.language ,
            ActionIcon: Switch(value: langProvider.CurrentLang =="en",
                onChanged: (value){
              langProvider.changeLang(value ? "en" :"ar");
                }),),
          SettingWidget(Title:AppLocalizations.of(context)!.logout,
            ActionIcon: Icon( Icons.logout,
            color:Theme.of(context).colorScheme.error ,size: 30 ,)),
        ],
      ),
    );
  }
}

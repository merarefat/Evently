import 'package:evently/Screen/Set_Up_Screen.dart';
import 'package:evently/Ui/add_event/Screens/add_event.dart';
import 'package:evently/Ui/auth/Screen/login_Screen.dart';
import 'package:evently/Ui/auth/Screen/register_Screen.dart';
import 'package:evently/core/AppRoute.dart';
import 'package:evently/core/App_Theme.dart';
import 'package:evently/providers/User_Provider.dart';
import 'package:evently/providers/events_provider.dart';
import 'package:evently/providers/lang_Provider.dart';
import 'package:evently/providers/theme_providers.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:toastification/toastification.dart';

import 'Screen/OnBoarding/OnboardingScreen.dart';
import 'Screen/splach.dart';
import 'Ui/Home/main_layout_Screen.dart';
import 'firebase_options.dart';
import 'gen_l10n/app_localizations.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MultiProvider(
       providers: [
         ChangeNotifierProvider(create: (_)=>ThemeProvider()),
         ChangeNotifierProvider(create: (_)=>LangProvider()),
         ChangeNotifierProvider<UserProvider>(create: (_)=>UserProvider()),
         ChangeNotifierProvider<EventsProvider>(create: (_)=>EventsProvider()),
       ],
     child: MyApp()),

  );
}

class MyApp extends StatelessWidget {
MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final themeProvider =Provider.of<ThemeProvider>(context);
    final langProvider = Provider.of<LangProvider>(context);
    return ToastificationWrapper(
      child: MaterialApp(
        title: 'Evently',
        theme: AppTheme.lightTheme ,
          darkTheme: AppTheme.darkTheme,
         themeMode: themeProvider.currentTheme ,
        // themeMode: ThemeMode.light    ,
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [Locale('en'), Locale('ar')],
        locale: Locale(langProvider.CurrentLang),
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoute.SplachScreen,
        routes: {
          AppRoute.SplachScreen: (_) => SplashScreen(),
          AppRoute.routeSetUp: (_) => const SetUpScreen(),
          AppRoute.routeName :(_) => OnboardingScreen(),
          AppRoute.routeMain_Layout: (_) => MainLayoutScreen(),
          AppRoute.LoginScreen:(_)=> LoginScreen(),
          AppRoute.register:(_)=>RegisterScreen(),
          AppRoute.addEvent:(_)=>AddEvent()
        },
      ),
    );
  }
}

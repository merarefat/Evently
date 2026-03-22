
import 'package:evently/Model/event.dart';
import 'package:evently/core/utils/firebase_Utils.dart';
import 'package:evently/providers/User_Provider.dart';
import 'package:evently/providers/events_provider.dart';
import 'package:evently/providers/theme_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import '../../gen_l10n/app_localizations.dart';
import '../../generated/assets.dart';
import '../Taps/1.Home/Home_Screen.dart';
import '../Taps/Profill/Profill_Screen.dart';
import '../Taps/favorite/favorite_Screen.dart';
import '../add_event/Screens/add_event.dart';


class MainLayoutScreen extends StatefulWidget {

  MainLayoutScreen({super.key});

  @override

  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int currentIndex= 0;
  List<Widget> taps =[
    HomeScreen(),
    FavoriteScreen(),
    ProfillScreen()
  ];

  @override
  void initState() {
     context.read<EventsProvider>().getAllEvents(
          context.read<UserProvider>().currentUser!.Id);
    //  TODO: implement initStatel
    }
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.read<ThemeProvider>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddEvent(),
            ),
          );        },
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex:currentIndex ,
        onDestinationSelected: (index){
         if(index ==1) {
           context.read<EventsProvider>().filterFavouriteEvemts(
           context.read<UserProvider>().currentUser?.Id ?? '');
         }

          setState(() {
            currentIndex=index;
          });
        }
        ,
        destinations: [
          NavigationDestination(
            icon: ImageIcon(AssetImage(Assets.imageHomeUnSelected)),
            label: AppLocalizations.of(context)!.home,
            selectedIcon: ImageIcon(AssetImage(Assets.imageHomeS)),
          ),

          NavigationDestination(
            icon: ImageIcon(AssetImage(Assets.imageHeartUn)),
            label: AppLocalizations.of(context)!.favorite,
            selectedIcon: ImageIcon(AssetImage(Assets.imageHeartS)),
          ),

          NavigationDestination(
            icon: ImageIcon(AssetImage(Assets.imageUserUn)),
            label: AppLocalizations.of(context)!.profill,
            selectedIcon: ImageIcon(AssetImage(Assets.imageUserS)),
          ),
        ],
      ),
      body: taps[currentIndex],

    );
  }
}


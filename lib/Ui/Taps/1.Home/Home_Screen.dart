
import 'package:evently/Model/event.dart';
import 'package:evently/Ui/Taps/1.Home/widget/appBar_Title.dart';
import 'package:evently/Ui/Taps/1.Home/widget/event_list_view.dart';
import 'package:evently/providers/events_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../Model/event-type.dart';
import '../../../core/utils/firebase_Utils.dart';
import '../../../generated/assets.dart';
import '../../../providers/User_Provider.dart';
import '../../../providers/theme_providers.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
late final EventsProvider eventsProvider;
  @override
  void initState() {
    eventsProvider = context.read<EventsProvider>();

  super.initState();


  }


  @override
  Widget build(BuildContext context) {

    final eventTypes =EventType.getEventtype(context);
    final heigth = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final isDark =  Theme.of(context).brightness == Brightness.dark;
    final userrovider = context.read<ThemeProvider>();
    final eventsprovider = context.watch<EventsProvider>();
    return DefaultTabController(
      length:eventTypes.length   ,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: AppbarTitle(),
          actions: [],
          toolbarHeight: heigth * 0.1,
          bottom: TabBar(
            isScrollable: true,
            tabAlignment:TabAlignment.start ,
            dividerHeight: 0,
            onTap: (index){
              context.read<EventsProvider>().changeSelectedIndex(index);

              if(index == 0){
                context.read<EventsProvider>().
                getAllEvents(context.read<UserProvider>()
                    .currentUser!.Id);
             setState(() {
             });}
              else{
                context.read<EventsProvider>().filterEventByEventType(
                eventTypes[index].name,
                context.read<UserProvider>().currentUser?.Id ?? "",);
                setState(() {}
                );};
            },
            tabs:
          eventTypes.map((eventTypes){
            return buildTab(eventTypes, context);
          }).toList(),
          ),
        ),
      body:EventListView(events: eventsprovider.selectedIndex == 0 ?
      eventsprovider.events :
      eventsprovider.FilterEvent) //Event.getEvents()

      ),
    );
  }

  Tab buildTab(EventType eventTypes, BuildContext context) {
    return Tab(
            child:Container(
              margin: EdgeInsets.symmetric(horizontal:10 ),
              padding: EdgeInsets.symmetric(vertical:10 ),
              child: Row(children: [
                 Icon(eventTypes.icon),
                SizedBox(width: 10,),
                Text(eventTypes.name,
                   style: Theme.of(context).textTheme.titleMedium,)

              ],),
            )     ,
          );
  }
}

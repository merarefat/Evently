import 'package:evently/Model/event.dart';
import 'package:evently/Ui/Taps/1.Home/widget/event_item.dart';
import 'package:flutter/material.dart';

class EventListView extends StatelessWidget {
 final List<Event> events;
   EventListView({super.key,required this.events});

  @override
  Widget build(BuildContext context) {
    return  ListView.separated(
      separatorBuilder: (context,index){
        return SizedBox(height: 16,);
      },
      padding: EdgeInsets.all(15),
      itemCount: events.length,
        itemBuilder: (context,index){
        return EventItem(
          event: events[index],  );
        });
}}

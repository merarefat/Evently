import 'package:evently/providers/events_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../1.Home/widget/event_list_view.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {

    var favEvents = context.watch<EventsProvider>().favouriteEvents;

    return favEvents.isEmpty
        ? const Center(child: Text("No Favorite Events"))
        : EventListView(
      events: favEvents,
    );
  }
}
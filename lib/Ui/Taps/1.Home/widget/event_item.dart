import 'package:evently/providers/User_Provider.dart';
import 'package:evently/providers/events_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../Model/event.dart';
import '../../../add_event/widgets/EditEventScreen.dart';

class EventItem extends StatelessWidget {
  final Event event;
  const EventItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    String imgpath = event.imgPath;
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    if (isDark && imgpath.contains("Light")) {
      imgpath = imgpath.replaceAll("Light", "Dark");
    } else if (!isDark && imgpath.contains("Dark")) {
      imgpath = imgpath.replaceAll("Dark", "Light");
    }

    return InkWell(
      onTap: () {

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => EditEventScreen(event: event)),
        );
      },
      child: Container(
          padding: const EdgeInsets.all(15),
          height: MediaQuery.sizeOf(context).height * 0.3,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                  image: AssetImage(imgpath), fit: BoxFit.fill)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DataContiner(event: event),
              TitleContiner(event: event),
            ],
          )),
    );
  }
}


class DataContiner extends StatelessWidget {
  final Event event;
  const DataContiner({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: Theme.of(context).colorScheme.outline, width: 2)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            event.eventTime.day.toString(),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary),
          ),
          Text(
            DateFormat("MMM").format(event.eventTime),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary),
          ),
        ],
      ),
    );
  }
}

class TitleContiner extends StatelessWidget {
  final Event event;
  const TitleContiner({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: Theme.of(context).colorScheme.outline, width: 2)),
      child: Row(
        children: [
          Expanded(
            child: Text(
              event.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary),
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: () {
              event.isFavourite = !event.isFavourite;
              context.read<EventsProvider>().updateIsFavourite(
                  event, context.read<UserProvider>().currentUser?.Id ?? '');
            },
            child: Icon(
              event.isFavourite ? Icons.favorite : Icons.favorite_border,
              color: Theme.of(context).colorScheme.primary,
            ),
          )
        ],
      ),
    );
  }
}
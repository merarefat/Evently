import 'package:flutter/foundation.dart';
import '../Model/event.dart';
import '../core/utils/firebase_Utils.dart';

class EventsProvider extends ChangeNotifier {
  List<Event> events = [];
  List<Event> FilterEvent = [];
  int selectedIndex = 0;
  List<Event> favouriteEvents = [];

  getAllEvents(String uid) async {
    events = await FirebaseUtils.getEventFromFirestore(uid);
    notifyListeners();
  }

  filterEventByEventType(String eventType, String uid) async {
    FilterEvent = await FirebaseUtils.filterByEventType(
        userId: uid, eventType: eventType);
    notifyListeners();
  }

  changeSelectedIndex(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  updateIsFavourite(Event event, String userId) {
    FirebaseUtils.updateEventFavourite(event, userId);

    // تعديل: تحديث القائمة المحلية فوراً
    if (event.isFavourite) {
      if (!favouriteEvents.any((e) => e.Id == event.Id)) {
        favouriteEvents.add(event);
      }
    } else {
      favouriteEvents.removeWhere((element) => element.Id == event.Id);
    }

    notifyListeners();
  }

  filterFavouriteEvemts(String userId) async {
    favouriteEvents = await FirebaseUtils.filterFavouriteEvent(userId: userId);
    notifyListeners();
  }

  updateEventInFirestore(Event event, String userId) {
    FirebaseUtils.updateEvent(event, userId);
    notifyListeners();
  }

  Future<void> deleteEventFromFirestore(String eventId, String userId) async {
    await FirebaseUtils.deleteEvent(eventId, userId);
    events.removeWhere((element) => element.Id == eventId);
    notifyListeners();
  }
}
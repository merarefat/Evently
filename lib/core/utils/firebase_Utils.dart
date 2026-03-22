import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/Model/event.dart';
import 'package:firebase_core/firebase_core.dart';
import '../../Model/Users.dart';

class FirebaseUtils {
  static CollectionReference<MyUser> getUserCollection() {
    return FirebaseFirestore.instance
        .collection(MyUser.usersCollection)
        .withConverter<MyUser>(
        fromFirestore: (snapshot, _) => MyUser.fromFirestore(snapshot.data()!),
        toFirestore: (user, _) => user.toFireStore());
  }

  static CollectionReference<Event> getEventsCollection(String userId) {
    return getUserCollection()
        .doc(userId)
        .collection(Event.collectionpPath)
        .withConverter<Event>(
        fromFirestore: (snapshot, _) => Event.fromFirestore(snapshot.data()!),
        toFirestore: (event, _) => event.toFireStore());
  }

  static Future<void> addUsersToFirestore(MyUser user) async {
    await getUserCollection().doc(user.Id).set(user);
  }

  static Future<void> addEventToFirestore(Event event, String userId) async {
    DocumentReference<Event> docRef = getEventsCollection(userId).doc();
    event.Id = docRef.id;
    await docRef.set(event);
  }

  Future<MyUser?> getUserFromFirestore(String Id) async {
    var docsnapshot = await getUserCollection().doc(Id).get();
    return docsnapshot.data();
  }

  static Future<List<Event>> getEventFromFirestore(String userId) async {
    QuerySnapshot<Event> querySnapshot =
    await getEventsCollection(userId).orderBy("eventTime").get();
    final events = querySnapshot.docs.map((doc) => doc.data()).toList();
    return events;
  }

  static filterByEventType(
      {required String userId, required String eventType}) async {
    QuerySnapshot<Event> querySnapshot = await getEventsCollection(
      userId,
    ).orderBy("eventTime").where("eventType", isEqualTo: eventType).get();
    final events = querySnapshot.docs.map((doc) => doc.data()).toList();
    return events;
  }

  static updateEventFavourite(Event event, String userId) {

    getEventsCollection(userId)
        .doc(event.Id)
        .update({"isFavourite": event.isFavourite});
  }

  static filterFavouriteEvent({required String userId}) async {
    QuerySnapshot<Event> querySnapshot = await getEventsCollection(userId)
        .orderBy("eventTime")
        .where("isFavourite", isEqualTo: true)
        .get();
    final events = querySnapshot.docs.map((doc) => doc.data()).toList();
    return events;
  }

  static Future<void> updateEvent(Event event, String userId) async {
    return getEventsCollection(userId).doc(event.Id).update(event.toFireStore());
  }

  static Future<void> deleteEvent(String eventId, String userId) async {
    return getEventsCollection(userId).doc(eventId).delete();
  }
}
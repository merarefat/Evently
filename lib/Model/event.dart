import 'package:evently/Model/event-type.dart';

import '../generated/assets.dart';

class Event{
  static const String collectionpPath ="events";
  String Id;
  String description;
  String title;
  String imgPath;
  DateTime eventTime;
  String eventType;
  bool isFavourite;

  Event({
    this.Id="",
    required this.description,
    required this.title,
    required this.imgPath,
    required this.eventTime,
    required this.eventType,
    this.isFavourite = false});

  Event.fromFirestore(Map<String,dynamic> map):this(
      Id: map["id"],
      title: map["title"],
      description:map["description"],
      eventTime: DateTime.fromMillisecondsSinceEpoch(map["eventTime"]),
      eventType: map["eventType"],
      imgPath: map["imgPath"],
      isFavourite: map["isFavourite"]
  );

  toFireStore(){
    return{
      "id":Id,
      "title":title,
      "description":description,
      "imgPath":imgPath,
      "eventTime":eventTime.millisecondsSinceEpoch ,
      "eventType":eventType,
      "isFavourite":isFavourite,
    };
  }

//   static List<Event> getEvents(){
//     return[
// Event(
//     title: "Sport Event Title",
//     imgPath: Assets.imageExhibitionLight ,
//     eventTime: DateTime(2026,2,3),
//     eventType: "Sport",
//     isFavourite: true ),
//       Event(
//           title: "Meeting Event Title",
//           imgPath: Assets.imageBookClubLight ,
//           eventTime: DateTime(2026,1,3),
//           eventType: "Meeting   ",
//           isFavourite: true ),
//       Event(
//           title: "Meeting for Updating The Development Method ",
//           imgPath: Assets.imageMeetingLight ,
//           eventTime: DateTime(2026,1,2),
//           eventType: "Meeting",
//           isFavourite: false  ),
//       Event(
//           title: "This is a Birthday Party ",
//           imgPath: Assets.imageBirthdayLight,
//           eventTime: DateTime(2026,1,2),
//           eventType: "Birthday",
//           isFavourite: false  ),
//       Event(
//           title: "Book Event Title",
//           imgPath: Assets.imageSportLight,
//           eventTime: DateTime(2026,1,2),
//           eventType: "BookClub",
//           isFavourite: false  )
//     ];
//   }
}
import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../gen_l10n/app_localizations.dart';
import '../generated/assets.dart';

class EventType{
  final IconData icon ;
  final String name ;
  final String imagePath ;
  EventType({required this.name, required this.icon, required this.imagePath});
  static List<EventType> getEventtype(BuildContext context){
    return[
      EventType(
          name:  AppLocalizations.of(context)!.all,
          icon: FontAwesomeIcons.brandsFontAwesome,
          imagePath: Assets.imageExhibitionLight),
      EventType(
          name:  AppLocalizations.of(context)!.sport,
          icon: FontAwesomeIcons.bicycle,
          imagePath:Assets.imageSportLight),
      EventType(
          name:  AppLocalizations.of(context)!.birthday,
          icon: FontAwesomeIcons.birthdayCake,
          imagePath: Assets.imageBirthdayLight),
      EventType(
          name:  AppLocalizations.of(context)!.metting,
          icon: FontAwesomeIcons.handshake,
          imagePath: Assets.imageMeetingLight),
      EventType(
          name:  AppLocalizations.of(context)!.book_club ,
          icon: FontAwesomeIcons.bookOpen ,
          imagePath:Assets.imageBookClubLight)
    ];
  }

}
import 'package:flutter/material.dart';

class LangProvider extends ChangeNotifier{
  String CurrentLang= "en";
  void changeLang(String lang){
    CurrentLang=lang;
    notifyListeners();
  }
}

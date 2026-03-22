import 'package:evently/Model/Users.dart';
import 'package:evently/core/utils/firebase_Utils.dart';
import 'package:flutter/foundation.dart';

class UserProvider  extends ChangeNotifier {
    MyUser? currentUser;
    updateUser(MyUser newUser){
       currentUser = newUser;
    }

}
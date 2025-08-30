import 'package:evently/firebase_service.dart';
import 'package:evently/models/user_model.dart';
import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  UserModel? currentUser;

  void updateCurrentUser(UserModel? user) {
    currentUser = user;
    notifyListeners();
  }

  bool checkIsFavourite(String eventId) {
    return currentUser!.favouriteEventsID.contains(eventId);
  }

  void addEventToFavourite(String eventId) {
    FirebaseService.addEventToFavourites(eventId);
    currentUser!.favouriteEventsID.add(eventId);
    notifyListeners();
  }

  void removeEventFromFavourite(String eventId) {
    FirebaseService.deleteEventFromFavourites(eventId);
    currentUser!.favouriteEventsID.remove(eventId);
    notifyListeners();
  }
}

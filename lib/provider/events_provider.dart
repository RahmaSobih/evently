import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/firebase_service.dart';
import 'package:evently/models/categery_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:flutter/material.dart';

class EventsProvider with ChangeNotifier {
  List<EventModel> allEvents = [];
  List<EventModel> displayEvents = [];
  List<EventModel> favouriteEvents = [];
  bool isLoading = false;

  Future<void> getEvents() async {
    allEvents = await FirebaseService.getEvents();
    displayEvents = allEvents;
    notifyListeners();
  }

  void filterEvents(CategoryModel? category) {
    if (category == null) {
      displayEvents = allEvents;
    } else {
      displayEvents = allEvents
          .where((event) => event.categoryModel == category)
          .toList();
    }
    notifyListeners();
  }

  void filterFavouriteEvents(List<String> favouriteIds) {
    favouriteEvents = allEvents
        .where((event) => favouriteIds.contains(event.id))
        .toList();
    notifyListeners();
  }

  Future<void> loadEvents() async {
    isLoading = true;
    notifyListeners();
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('events')
          .get();
      final events = snapshot.docs
          .map((doc) => EventModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      print('Error loading');
    }
    isLoading = false;
    notifyListeners();
  }
}

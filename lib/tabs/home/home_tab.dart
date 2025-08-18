import 'package:evently/firebase_service.dart';
import 'package:evently/models/categery_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/tabs/home/home_header.dart';
import 'package:flutter/material.dart';
import 'package:evently/widgets/event_item.dart';

class HomeTab extends StatefulWidget {
  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  List<EventModel> allERvents = [];
  List<EventModel> displayEvents = [];

  @override
  void initState() {
    super.initState();
    getEvents();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HomeHeader(filterEvents: filterEvents),
        SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (_, index) => EventItem(displayEvents[index]),
            separatorBuilder: (_, _) => SizedBox(height: 16),
            itemCount: displayEvents.length,
          ),
        ),
      ],
    );
  }

  Future<void> getEvents() async {
    allERvents = await FirebaseService.getEvents();
    displayEvents = allERvents;
    setState(() {});
  }

  void filterEvents(CategoryModel? category) {
    if (category == null) {
      displayEvents = allERvents;
    } else {
      displayEvents = allERvents
          .where((event) => event.categoryModel == category)
          .toList();
    }
    setState(() {});
  }
}

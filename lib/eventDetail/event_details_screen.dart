import 'package:evently/app_theme.dart';
import 'package:evently/eventDetail/edit_event_screen.dart';
import 'package:evently/firebase_service.dart';
import 'package:evently/models/categery_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/provider/events_provider.dart';
import 'package:evently/provider/settings_provider.dart';
import 'package:evently/tabs/home/tab_item.dart';
import 'package:evently/widgets/default_elevated_button.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatefulWidget {
  EventModel? event;

  EventDetailsScreen({this.event});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  int currentIndex = 0;

  DateFormat dateFormat = DateFormat('d/M/yyyy');

  DateFormat timeFormat = DateFormat('hh:mm a');

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Event Details')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/images/${widget.event!.categoryModel.imageName}.png',
                  height: MediaQuery.sizeOf(context).height * 0.25,
                  width: double.infinity,
                  fit: BoxFit.fill,
                ),
              ),
            ),

            DefaultTabController(
              length: CategoryModel.categories.length,
              child: TabBar(
                tabAlignment: TabAlignment.start,
                isScrollable: true,
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                labelPadding: EdgeInsets.only(right: 10),
                padding: EdgeInsets.only(left: 16),
                tabs: CategoryModel.categories
                    .map(
                      (category) => TabItem(
                        label: category.name,
                        icon: category.icon,
                        isSelected:
                            currentIndex ==
                            CategoryModel.categories.indexOf(category),
                        selectedForegroundColor: settingsProvider.isDark
                            ? AppTheme.black
                            : AppTheme.white,
                        unSelectedForegroundColor: AppTheme.primary,
                        selectedBackgroundColor: AppTheme.primary,
                      ),
                    )
                    .toList(),
              ),
            ),

            SizedBox(height: 16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Title", style: textTheme.titleMedium),
                  SizedBox(height: 8),
                  TextField(
                    controller: TextEditingController(
                      text: widget.event!.title,
                    ),
                    readOnly: true,
                    decoration: InputDecoration(),
                  ),
                  SizedBox(height: 16),
                  Text("Description", style: textTheme.titleMedium),
                  SizedBox(height: 8),
                  TextField(
                    controller: TextEditingController(
                      text: widget.event!.description,
                    ),
                    readOnly: true,
                    decoration: InputDecoration(),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/date.svg',
                        colorFilter: ColorFilter.mode(
                          settingsProvider.isDark
                              ? AppTheme.white
                              : AppTheme.black,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: 10),
                      Text("Event Date", style: textTheme.titleMedium),
                      Spacer(),
                      Text(
                        dateFormat.format(widget.event!.dateTime),
                        style: textTheme.titleMedium!.copyWith(
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/time.svg',
                        colorFilter: ColorFilter.mode(
                          settingsProvider.isDark
                              ? AppTheme.white
                              : AppTheme.black,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: 10),
                      Text("Event Time", style: textTheme.titleMedium),
                      Spacer(),
                      Text(
                        timeFormat.format(widget.event!.dateTime),
                        style: textTheme.titleMedium!.copyWith(
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  DefaultElevatedButton(
                    lable: 'Update Event',
                    onPressed: () async {
                      final updatedEvent = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EditEventScreen(event: widget.event),
                        ),
                      );
                      if (updatedEvent != null && updatedEvent is EventModel) {
                        setState(() {
                          widget.event = updatedEvent;
                          Provider.of<EventsProvider>(
                            context,
                            listen: false,
                          ).loadEvents();
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

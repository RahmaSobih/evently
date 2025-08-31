import 'package:evently/app_theme.dart';
import 'package:evently/firebase_service.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/models/categery_model.dart';
import 'package:evently/provider/settings_provider.dart';
import 'package:evently/tabs/home/tab_item.dart';
import 'package:evently/ui_utils.dart';
import 'package:evently/widgets/default_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EditEventScreen extends StatefulWidget {
  static const String routeName = '/edit-event';
  EventModel? event;

  EditEventScreen({this.event});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late DateTime selectedDateTime;
  late CategoryModel selectedCategory;

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  DateFormat dateFormat = DateFormat('d/M/yyyy');
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.event!.title);
    descriptionController = TextEditingController(
      text: widget.event!.description,
    );
    selectedDate = widget.event!.dateTime;
    selectedTime = TimeOfDay.fromDateTime(widget.event!.dateTime);
    selectedCategory = widget.event!.categoryModel;
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Event"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.edit, color: AppTheme.primary),
          ),
          IconButton(
            onPressed: deleteEvent,
            icon: Icon(Icons.delete, color: AppTheme.red),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(right: 16, left: 16, bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/images/${selectedCategory.imageName}.png',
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
                  onTap: (index) {
                    if (currentIndex == index) return;
                    currentIndex = index;
                    selectedCategory = CategoryModel.categories[currentIndex];
                    setState(() {});
                  },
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
                      controller: titleController,
                      decoration: InputDecoration(),
                    ),
                    SizedBox(height: 16),
                    Text("Description", style: textTheme.titleMedium),
                    SizedBox(height: 8),
                    TextField(
                      controller: descriptionController,
                      maxLines: 2,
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
                        InkWell(
                          onTap: () async {
                            DateTime? date = await showDatePicker(
                              context: context,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(Duration(days: 365)),
                              initialEntryMode:
                                  DatePickerEntryMode.calendarOnly,
                            );
                            if (date != null) {
                              setState(() {
                                selectedDate = date;
                              });
                            }
                          },
                          child: Text(
                            selectedDate == null
                                ? 'Choose Date'
                                : dateFormat.format(selectedDate!),
                            style: textTheme.titleMedium!.copyWith(
                              color: AppTheme.primary,
                            ),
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
                        InkWell(
                          onTap: () async {
                            TimeOfDay? time = await showTimePicker(
                              context: context,
                              initialTime: selectedTime!,
                            );
                            if (time != null) {
                              setState(() {
                                selectedTime = time;
                              });
                            }
                          },
                          child: Text(
                            selectedTime!.format(context),
                            style: textTheme.titleMedium!.copyWith(
                              color: AppTheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    DefaultElevatedButton(lable: 'Save', onPressed: saveEvent),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void deleteEvent() {
    FirebaseService.deleteEvent(widget.event!.id)
        .then((_) {
          Navigator.of(context).pop(true);
          UiUtils.showSuccessMessage('Event deleted successfully');
        })
        .catchError((_) {
          UiUtils.showErrorMessage('failed to delete event');
        });
  }

  void saveEvent() async {
    DateTime updateDateTime = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      selectedTime!.hour,
      selectedTime!.minute,
    );
    EventModel updatedEvent = EventModel(
      userId: widget.event!.userId,
      categoryModel: selectedCategory,
      title: titleController.text,
      description: descriptionController.text,
      dateTime: updateDateTime,
      id: widget.event!.id,
    );
    FirebaseService.updateEvent(updatedEvent)
        .then((_) {
          Navigator.of(context).pop(true);
          UiUtils.showSuccessMessage('Event updated successfully');
        })
        .catchError((_) {
          UiUtils.showErrorMessage('failed to updated event');
        });
  }
}

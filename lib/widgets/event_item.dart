import 'dart:math';

import 'package:evently/app_theme.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/provider/events_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventItem extends StatelessWidget {
  EventModel event;

  EventItem(this.event);
  @override
  Widget build(BuildContext context) {
    UserProvider userProvider = Provider.of<UserProvider>(context);
    bool isFavourite = userProvider.checkIsFavourite(event.id);
    Size screenSize = MediaQuery.sizeOf(context);
    TextTheme textTheme = Theme.of(context).textTheme;

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            'assets/images/${event.categoryModel.imageName}.png',
            height: screenSize.height * 0.26,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        Container(
          margin: EdgeInsets.all(8),
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppTheme.white,
          ),
          child: Column(
            children: [
              Text(
                '${event.dateTime.day}',
                style: textTheme.titleLarge!.copyWith(color: AppTheme.primary),
              ),
              Text(
                DateFormat('MMM').format(event.dateTime),
                style: textTheme.titleSmall!.copyWith(color: AppTheme.primary),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 8,
          width: screenSize.width - 32,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppTheme.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    event.title,
                    style: textTheme.titleSmall!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.black,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 8),
                InkWell(
                  onTap: () {
                    if (isFavourite) {
                      userProvider.removeEventFromFavourite(event.id);
                      Provider.of<EventsProvider>(
                        context,
                        listen: false,
                      ).filterFavouriteEvents(
                        userProvider.currentUser!.favouriteEventsID,
                      );
                    } else {
                      userProvider.addEventToFavourite(event.id);
                    }
                  },
                  child: Icon(
                    isFavourite ? Icons.favorite : Icons.favorite_outline,
                    size: 24,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

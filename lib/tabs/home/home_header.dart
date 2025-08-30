import 'package:evently/app_theme.dart';
import 'package:evently/models/categery_model.dart';
import 'package:evently/provider/events_provider.dart';
import 'package:evently/provider/settings_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/tabs/home/tab_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatefulWidget {
  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    EventsProvider eventsProvider = Provider.of<EventsProvider>(context);
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);

    return Container(
      padding: EdgeInsetsDirectional.only(start: 16, bottom: 16),
      decoration: BoxDecoration(
        color: settingsProvider.isDark
            ? AppTheme.backgroundDark
            : AppTheme.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome Back ✨', style: textTheme.titleSmall),
            Text(
              Provider.of<UserProvider>(context).currentUser!.name,
              style: textTheme.headlineSmall,
            ),
            SizedBox(height: 16),
            DefaultTabController(
              length: CategoryModel.categories.length + 1,
              child: TabBar(
                isScrollable: true,
                dividerColor: Colors.transparent,
                indicatorColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                labelPadding: EdgeInsets.only(right: 10),
                onTap: (index) {
                  if (currentIndex == index) return;
                  currentIndex = index;
                  CategoryModel? selectedCategory = currentIndex == 0
                      ? null
                      : CategoryModel.categories[currentIndex - 1];
                  eventsProvider.filterEvents(selectedCategory);
                  setState(() {});
                },
                tabs: [
                  TabItem(
                    label: 'All',
                    icon: Icons.ac_unit_outlined,
                    isSelected: currentIndex == 0,
                    selectedForegroundColor: settingsProvider.isDark
                        ? AppTheme.white
                        : AppTheme.primary,
                    unSelectedForegroundColor: AppTheme.white,
                    selectedBackgroundColor: settingsProvider.isDark
                        ? AppTheme.primary
                        : AppTheme.white,
                  ),
                  ...CategoryModel.categories
                      .map(
                        (Category) => TabItem(
                          label: Category.name,
                          icon: Category.icon,
                          isSelected:
                              currentIndex ==
                              CategoryModel.categories.indexOf(Category) + 1,
                          selectedForegroundColor: settingsProvider.isDark
                              ? AppTheme.white
                              : AppTheme.primary,
                          unSelectedForegroundColor: AppTheme.white,
                          selectedBackgroundColor: settingsProvider.isDark
                              ? AppTheme.primary
                              : AppTheme.white,
                        ),
                      )
                      .toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

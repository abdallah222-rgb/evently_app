import 'dart:developer';

import 'package:evently/core/resources/colors_manager.dart';
import 'package:evently/core/resources/contant_manager.dart';
import 'package:evently/core/routes_manager/routes_manager.dart';
import 'package:evently/core/widgets/custom_event.dart';
import 'package:evently/core/widgets/custom_tab_bar.dart';
import 'package:evently/data/DM/categorydm.dart';
import 'package:evently/data/DM/userDM.dart';
import 'package:evently/data/event/event_dm.dart';
import 'package:evently/data/firebase_service/firebase_service.dart';
import 'package:evently/provide/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../l10n/app_localizations.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  CategoryDM selectedCategory = ConstantManager.categories[0];
  late ConfigProvider configProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    configProvider = Provider.of<ConfigProvider>(context, listen: false);
    configProvider.updateFavEvents();
    log("${UserDM.currentUser!.favoriteEventsId.length}");
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            color: ColorsManager.blue,
          ),

          height: 174.h,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [
                    Text(
                      AppLocalizations.of(context)!.welcome_back,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text(
                      UserDM.currentUser!.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          color: ColorsManager.white,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          'Cairo , Egypt',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              CustomTabBar(
                onCategoryTabClicked: (category) {
                  setState(() {
                    selectedCategory = category;
                  });
                },
                categories: ConstantManager.categories,
                selectedBackground: ColorsManager.light,
                unSelectedBackground: Colors.transparent,
                selectedLabel: ColorsManager.blue,
                unSelectedLabel: ColorsManager.white,
                borderColor: ColorsManager.white,
              ),
            ],
          ),
        ),

        StreamBuilder(
          stream: FirebaseServices.getEventsRealTimeFromFireStore(
            selectedCategory,
          ),

          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Text('Error');
            }

            List<EventDM> events = snapshot.data ?? [];
            return Expanded(
              child: ListView.builder(
                itemBuilder:
                    (context, index) => InkWell(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RoutesManager.eventDetails,
                          arguments: events[index],
                        );
                      },
                      child: CustomEvent(
                        event: events[index],

                        isFavorite: UserDM.currentUser!.favoriteEventsId
                            .contains(events[index].id),
                      ),
                    ),

                itemCount: events.length,
              ),
            );
          },
        ),
      ],
    );
  }
}

import 'package:evently/core/extensions/date_extension.dart';
import 'package:evently/core/resources/assets_manager.dart';
import 'package:evently/core/resources/contant_manager.dart';
import 'package:evently/core/resources/dialog_utils.dart';
import 'package:evently/core/routes_manager/routes_manager.dart';
import 'package:evently/core/widgets/custom_elevated_button.dart';
import 'package:evently/core/widgets/custom_tab_bar.dart';
import 'package:evently/core/widgets/custom_text_button.dart';
import 'package:evently/core/widgets/custom_text_form_field.dart';
import 'package:evently/data/DM/categorydm.dart';
import 'package:evently/data/DM/userDM.dart';
import 'package:evently/data/event/event_dm.dart';
import 'package:evently/data/firebase_service/firebase_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocode/geocode.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../core/resources/colors_manager.dart';

import '../../l10n/app_localizations.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key, this.event});

  final EventDM? event;

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  bool isLocationSelected = false;
  String selectedLocation = "";

  late TextEditingController titleController;
  late TextEditingController descriptionController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  CategoryDM selectedCategory = ConstantManager.categoriesWithoutAll[0];
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  LatLng? location;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    titleController = TextEditingController();
    descriptionController = TextEditingController();
    _initEditingData();
  }

  _initEditingData() {
    if (widget.event != null) {
      titleController.text = widget.event!.title;
      descriptionController.text = widget.event!.description;
      selectedCategory = widget.event!.category;
      selectedDate = widget.event!.dateTime;
      selectedTime = TimeOfDay(
        hour: widget.event!.dateTime.hour,
        minute: widget.event!.dateTime.minute,
      );
      location = LatLng(widget.event!.lat!, widget.event!.long!);
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    titleController.dispose();
    descriptionController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String locationTitle = AppLocalizations.of(context)!.select_the_location;
    return Scaffold(
      appBar: AppBar(
        title:
        widget.event == null
            ? Text(AppLocalizations.of(context)!.create_event)
            : Text("Edite Event"),
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: REdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  clipBehavior: Clip.hardEdge,
                  borderRadius: BorderRadius.circular(16.r),
                  child: Image.asset(
                    selectedCategory.imagePath ?? ImagesManager.sports,
                  ),
                ),
                SizedBox(height: 16.h),
                CustomTabBar(
                  initiatedIndex: ConstantManager.categoriesWithoutAll.indexOf(
                    selectedCategory,
                  ),
                  onCategoryTabClicked: onCategoryItemClicked,
                  categories: ConstantManager.categoriesWithoutAll,
                  selectedBackground: ColorsManager.blue,
                  unSelectedBackground: Colors.transparent,
                  selectedLabel: ColorsManager.white,
                  unSelectedLabel: ColorsManager.blue,
                  borderColor: ColorsManager.blue,
                ),
                SizedBox(height: 10.h),
                Text(
                  AppLocalizations.of(context)!.title,
                  style: Theme
                      .of(context)
                      .textTheme
                      .bodySmall,
                ),
                SizedBox(height: 10.h),
                CustomTextFormField(
                  validator: (value) {
                    if (value == null || value
                        .trim()
                        .isEmpty) {
                      return AppLocalizations.of(context)!.plz_title;
                    }
                    if (value
                        .trim()
                        .length < 5) {
                      return AppLocalizations.of(context)!.sorry_title;
                    }
                    return null;
                  },
                  controller: titleController,
                  labelText: AppLocalizations.of(context)!.event_title,
                  prefixIcon: Icons.edit_note_rounded,
                ),
                SizedBox(height: 10.h),
                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme
                      .of(context)
                      .textTheme
                      .bodySmall,
                ),
                SizedBox(height: 10.h),
                CustomTextFormField(
                  validator: (value) {
                    if (value == null || value
                        .trim()
                        .isEmpty) {
                      return AppLocalizations.of(context)!.plz_description;
                    }
                    if (value
                        .trim()
                        .length < 5) {
                      return AppLocalizations.of(context)!.sorry_description;
                    }
                    return null;
                  },
                  controller: descriptionController,
                  labelText: AppLocalizations.of(context)!.description,
                  maxLines: 3,
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Icon(Icons.date_range_outlined),
                    SizedBox(width: 16.w),
                    Text(
                      selectedDate.toFormattedDate,
                      style: Theme
                          .of(context)
                          .textTheme
                          .bodySmall,
                    ),
                    Spacer(),
                    CustomTextButton(
                      text: AppLocalizations.of(context)!.choose_date,
                      onPress: _showEventDate,
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                Row(
                  children: [
                    Icon(Icons.access_time_rounded),
                    SizedBox(width: 16.w),
                    Text(
                      "${selectedTime.hour} : ${selectedTime.minute}",
                      style: Theme
                          .of(context)
                          .textTheme
                          .bodySmall,
                    ),
                    Spacer(),
                    CustomTextButton(
                      text: AppLocalizations.of(context)!.choose_time,
                      onPress: _showEventTime,
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                CustomElevatedButton(
                  title: isLocationSelected ? selectedLocation : locationTitle,
                  onPress: () {
                    Navigator.pushNamed(
                      context,
                      RoutesManager.locationScreen,
                    ).then((newLocation) async {
                      if (newLocation != null) {
                        location = newLocation as LatLng;
                        GeoCode geoCode = GeoCode();
                        var response = await geoCode.reverseGeocoding(
                          latitude: newLocation.latitude,
                          longitude: newLocation.longitude,
                        );

                        "${response.countryCode}, ${response.city}";
                        isLocationSelected = true;
                        selectedLocation =
                        "${response.countryCode}, ${response.city}";

                        setState(() {});
                      }
                    });
                  },
                ),
                SizedBox(height: 10.h),
                CustomElevatedButton(
                  title:
                  widget.event == null
                      ? AppLocalizations.of(context)!.add_event
                      : AppLocalizations.of(context)!.update_event,
                  onPress: widget.event == null ? createEvent : updateEvent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onCategoryItemClicked(CategoryDM category) {
    print(category.categoryName);
    setState(() {
      selectedCategory = category;
    });
  }

  void createEvent() async {
    if (!formKey.currentState!.validate()) return;
try{
  selectedDate = selectedDate.copyWith(
    hour: selectedTime.hour,
    minute: selectedTime.minute,
  );
  EventDM event = EventDM(
    userId: UserDM.currentUser!.id,

    title: titleController.text,
    description: descriptionController.text,
    category: selectedCategory,
    dateTime: selectedDate,
    lat: location!.latitude,
    long: location!.longitude,
  );

  await FirebaseServices.addEventToFireStore (event);
  Navigator.pop(context);

}catch (e){
  DialogUtils.showMessageDialog(context, AppLocalizations.of(context)!.you_must_select_location,negButton: AppLocalizations.of(context)!.try_again,negAction: (){
    DialogUtils.hideDialog(context);
  });
}




  }

  updateEvent() async {
    selectedDate = selectedDate.copyWith(
      hour: selectedTime.hour,
      minute: selectedTime.minute,
    );
    EventDM event = EventDM(
      userId: UserDM.currentUser!.id,
      id: widget.event!.id,

      title: titleController.text,
      description: descriptionController.text,
      category: selectedCategory,
      dateTime: selectedDate,
      lat: location?.latitude,
      long: location?.longitude,
    );
    await FirebaseServices.updateEvent(event);

    Navigator.pushNamed(context, RoutesManager.mainLayout);
  }

  void _showEventDate() async {
    selectedDate =
        await showDatePicker(
          context: context,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(Duration(days: 356)),
          initialDate: DateTime.now(),
        ) ??
            selectedDate;
    setState(() {});
  }

  void _showEventTime() async {
    selectedTime =
        await showTimePicker(context: context, initialTime: TimeOfDay.now()) ??
            selectedTime;
    selectedDate = selectedDate.copyWith(
      hour: selectedTime.hour,
      minute: selectedTime.minute,
    );
    setState(() {});
  }
}

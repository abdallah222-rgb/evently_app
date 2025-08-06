import 'package:evently/core/extensions/date_extension.dart';
import 'package:evently/core/resources/colors_manager.dart';
import 'package:evently/core/routes_manager/routes_manager.dart';
import 'package:evently/data/DM/userDM.dart';
import 'package:evently/data/event/event_dm.dart';
import 'package:evently/data/firebase_service/firebase_service.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/presentation/event_detailes/widgets/location_address.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EventDetails extends StatelessWidget {
  const EventDetails({super.key, required this.event});

  final EventDM event;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.event_details),
        actions:
            event.userId == UserDM.currentUser!.id
                ? [
                  IconButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        RoutesManager.createEvent,
                        arguments: event,
                      );
                    },
                    icon: Icon(Icons.edit, color: ColorsManager.blue),
                  ),
                  IconButton(
                    onPressed: () async {
                      await FirebaseServices.deleteEvent(event);
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.delete, color: ColorsManager.red),
                  ),
                  SizedBox(width: 4.w),
                ]
                : [],
      ),
      body: ListView(
        padding: REdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Image.asset(event.category.imagePath!),
          ),

          SizedBox(height: 16.h),

          Text(
            event.title,
            style: GoogleFonts.inter(
              fontSize: 24.sp,
              color: ColorsManager.blue,
              fontWeight: FontWeight.w500,
            ),
          ),

          SizedBox(height: 16.h),

          Container(
            padding: REdgeInsets.all(10),
            decoration: BoxDecoration(
              color: ColorsManager.light,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(width: 1.w, color: ColorsManager.blue),
            ),

            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: ColorsManager.blue,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: REdgeInsets.all(8),

                  child: Icon(
                    Icons.calendar_month,
                    color: ColorsManager.white,
                    size: 30.sp,
                  ),
                ),
                SizedBox(width: 10.w),
                Column(
                  children: [
                    Text(
                      event.dateTime.toFormattedDate,
                      style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: ColorsManager.blue,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      event.dateTime.toFormattedTime,
                      style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: ColorsManager.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 16.h),

          LocationAddress(late: event.lat ?? 0.0, lang: event.long ?? 0.0),

          SizedBox(height: 16.h),

          Container(
            decoration: BoxDecoration(
              border: Border.all(width: 1.5.w, color: ColorsManager.blue),
              borderRadius: BorderRadius.circular(24.r),
              color: Colors.transparent,
            ),
            height: 200.h,
            width: double.infinity,

            child: ClipRRect(
              borderRadius: BorderRadius.circular(24.r),
              child: GoogleMap(
                zoomGesturesEnabled: false,
                tiltGesturesEnabled: false,
                scrollGesturesEnabled: false,
                rotateGesturesEnabled: false,

                markers: {
                  Marker(
                    markerId: MarkerId("1"),
                    position: LatLng(event.lat!, event.long!),
                  ),
                },
                initialCameraPosition: CameraPosition(
                  target: LatLng(event.lat!, event.long!),
                  zoom: 16,
                ),
              ),
            ),
          ),

          SizedBox(height: 16.h),

          Text(
            AppLocalizations.of(context)!.description,
            style: GoogleFonts.inter(
              fontSize: 20.sp,
              fontWeight: FontWeight.w500,
              color: ColorsManager.blue,
            ),
          ),

          SizedBox(height: 8.h),

          Text(event.description, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

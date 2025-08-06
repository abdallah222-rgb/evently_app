import 'package:evently/core/resources/colors_manager.dart';
import 'package:evently/data/event/event_dm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocode/geocode.dart';
import 'package:google_fonts/google_fonts.dart';

class MapItemWidget extends StatefulWidget {
  const MapItemWidget({super.key, required this.eventDM});

  final EventDM eventDM;

  @override
  State<MapItemWidget> createState() => _MapItemWidgetState();
}

class _MapItemWidgetState extends State<MapItemWidget> {
  String locationTitle = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    locationItem();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.all(8),
      width: 270.h,

      decoration: BoxDecoration(
        color: ColorsManager.light,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: ColorsManager.blue, width: 1.h),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: REdgeInsets.all(8.0),
              child: Image.asset(
                widget.eventDM.category.imagePath!,
                height: double.infinity,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: REdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    widget.eventDM.description,
                    style: GoogleFonts.inter(
                      color: ColorsManager.blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    locationTitle,
                    style: GoogleFonts.inter(
                      color: ColorsManager.black10,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void locationItem() async {
    GeoCode geoCode = GeoCode();
    var response = await geoCode.reverseGeocoding(
      latitude: widget.eventDM.lat!,
      longitude: widget.eventDM.long!,
    );
    locationTitle = "${response.countryCode}, ${response.city}";
    setState(() {});
  }
}

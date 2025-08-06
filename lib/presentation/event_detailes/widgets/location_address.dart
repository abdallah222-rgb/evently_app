import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocode/geocode.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/resources/colors_manager.dart';

class LocationAddress extends StatefulWidget {
  const LocationAddress({super.key, required this.late, required this.lang});

  final double late;
  final double lang;

  @override
  State<LocationAddress> createState() => _LocationAddressState();
}

class _LocationAddressState extends State<LocationAddress> {
  @override
  void initState() {
    // TODO: implement initState
    _covertLocationAddress();
    super.initState();
  }

  String address = "";

  _covertLocationAddress() async {
    GeoCode geoCode = GeoCode();
    var response = await geoCode.reverseGeocoding(
      latitude: widget.late,
      longitude: widget.lang,
    );

    address = "${response.countryCode}, ${response.city}";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
              Icons.location_searching_sharp,
              color: ColorsManager.white,
              size: 30.sp,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              address,
              style: GoogleFonts.inter(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: ColorsManager.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

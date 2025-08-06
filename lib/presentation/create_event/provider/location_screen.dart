import 'package:evently/core/resources/colors_manager.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/presentation/create_event/provider/selected_location_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SelectedLocationProvider(),

      child: Consumer<SelectedLocationProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            body: Column(
              children: [
                Expanded(
                  child: GoogleMap(
                    onMapCreated: (controller) {
                      provider.googleMapController = controller;
                    },
                    onTap: (newLocation) {
                      provider.changeSelectedLocation(newLocation);
                      Navigator.pop(context, provider.selectedLocation);
                    },
                    initialCameraPosition: provider.initialCameraPosition,
                    markers: provider.markers,
                  ),
                ),
                Container(
                  padding: REdgeInsets.all(16),
                  alignment: Alignment.center,
                  width: double.infinity,
                  color: ColorsManager.blue,
                  child: Text(
                    AppLocalizations.of(context)!.tap_on_location_to_select,
                    style: GoogleFonts.inter(
                      fontSize: 20.sp,
                      color: ColorsManager.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

import 'package:evently/data/DM/categorydm.dart';
import 'package:evently/presentation/main_layout/tabs/maps/widgets/map_item_widget.dart';
import 'package:evently/provide/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../../../../data/event/event_dm.dart';
import '../../../../data/firebase_service/firebase_service.dart';

class Maps extends StatefulWidget {
  const Maps({super.key});

  @override
  State<Maps> createState() => _MapsState();
}

class _MapsState extends State<Maps> {
  late ConfigProvider mainProvider;
  bool isMapLoading = true;

  @override
  void initState() {
    super.initState();
    mainProvider = Provider.of<ConfigProvider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    mainProvider = Provider.of<ConfigProvider>(context);

    return Consumer<ConfigProvider>(
      builder: (context, value, child) {
        return Center(
          child: Stack(
            children: [
              GoogleMap(
                onMapCreated: (controller) {
                  value.googleMapController = controller;
                  setState(() {
                    isMapLoading = false;
                  });
                },
                zoomControlsEnabled: false,
                markers: value.markers,
                mapType: MapType.normal,
                initialCameraPosition: value.initialCameraPosition,
              ),

              if (isMapLoading)
                const Center(child: CircularProgressIndicator()),

              Positioned(
                bottom: 20.h,
                left: 0,
                right: 0,
                child: SizedBox(
                  height: 120.h,
                  child: StreamBuilder(
                    stream: FirebaseServices.getEventsRealTimeFromFireStore(
                      CategoryDM(
                        id: "0",
                        categoryName: "All",
                        iconpath: Icons.home,
                      ),
                    ),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return const Center(child: Text('Error'));
                      }

                      List<EventDM> events = snapshot.data ?? [];

                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: events.length,
                        itemBuilder:
                            (context, index) => InkWell(
                              onTap: () {
                                mainProvider.goToMyLocation(
                                  LatLng(
                                    events[index].lat!,
                                    events[index].long!,
                                  ),
                                );
                              },
                              child: MapItemWidget(eventDM: events[index]),
                            ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

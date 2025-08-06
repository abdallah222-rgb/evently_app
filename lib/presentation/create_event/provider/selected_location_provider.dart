import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class SelectedLocationProvider extends ChangeNotifier {
  CameraPosition initialCameraPosition = const CameraPosition(
    target: LatLng(27.311418861100897, 30.971484077401186),
    zoom: 9,
  );
  Set<Marker> markers = {
    Marker(
      markerId: MarkerId('1'),
      infoWindow: InfoWindow(title: "hello"),
      visible: true,
      position: LatLng(27.311418861100897, 30.971484077401186),
      draggable: true,
    ),
  };
  late GoogleMapController googleMapController;

  goToMyLocation(LatLng location) {
    googleMapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(location.latitude, location.longitude),
          zoom: 15,
        ),
      ),
    );

    markers = {
      Marker(
        markerId: MarkerId('1'),
        infoWindow: InfoWindow(title: "hello"),
        visible: true,
        position: LatLng(location.latitude, location.longitude),
        draggable: true,
      ),
    };
    notifyListeners();
  }

  LatLng? selectedLocation;

  changeSelectedLocation(LatLng newLocation) {
    selectedLocation = newLocation;
    goToMyLocation(newLocation);

    notifyListeners();
  }
}

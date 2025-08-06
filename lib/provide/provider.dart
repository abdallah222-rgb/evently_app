import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/event/event_dm.dart';
import '../data/firebase_service/firebase_service.dart';

class ConfigProvider extends ChangeNotifier {
  ThemeMode currentTheme = ThemeMode.light;

  bool get isLight => currentTheme == ThemeMode.light;

  void changeAppTheme(ThemeMode newTheme) async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    await sharedPrefs.setString(
      "theme",
      newTheme == ThemeMode.dark ? "Dark" : "Light",
    );
    if (currentTheme == newTheme) return;
    currentTheme = newTheme;
    notifyListeners();
  }

  String currentLang = 'en';

  bool get isEnglish => currentLang == 'en';

  void changeAppLang(String newLang) async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    await sharedPrefs.setString("lang", newLang);
    if (currentLang == newLang) return;
    currentLang = newLang;
    notifyListeners();
  }

  Location location = Location();
  String locationMessage = "get location";

  getLocation() async {
    bool isPermissionEnabled = await _checkPermission();
    if (!isPermissionEnabled) {
      locationMessage = " permission is un enabled";
      notifyListeners();
    }
    bool isServiceEnabled = await _checkService();
    if (!isServiceEnabled) {
      locationMessage = "service is not enabled";
    }
    var myLocation = await location.getLocation();
    goToMyLocation(LatLng(myLocation.latitude ?? 0, myLocation.longitude ?? 0));
    notifyListeners();
  }

  Future<bool> _checkPermission() async {
    PermissionStatus permissionStatus = await location.hasPermission();
    if (permissionStatus == PermissionStatus.denied) {
      permissionStatus = await location.requestPermission();
    }
    return permissionStatus == PermissionStatus.granted;
  }

  Future<bool> _checkService() async {
    bool isServiceEnabled = await location.serviceEnabled();
    if (!isServiceEnabled) {
      isServiceEnabled = await location.requestService();
    }
    return isServiceEnabled;
  }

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

  streamLocation() {
    location.onLocationChanged.listen((location) {
      goToMyLocation(LatLng(location.latitude ?? 0, location.longitude ?? 0));
    });
  }

  List<EventDM> favEvents = [];

  void updateFavEvents() async {
    favEvents = await FirebaseServices.getFavouriteEvents();
    notifyListeners();
  }
}

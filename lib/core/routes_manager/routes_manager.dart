import 'package:evently/data/event/event_dm.dart';
import 'package:evently/presentation/create_event/create_event_screen.dart';
import 'package:evently/presentation/create_event/provider/location_screen.dart';
import 'package:evently/presentation/main_layout/main_layout.dart';
import 'package:evently/presentation/reset_password/reset_password.dart';
import 'package:evently/presentation/splash/splash_screen.dart';
import 'package:flutter/cupertino.dart';
import '../../presentation/authentication/sign in/sign_in.dart';
import '../../presentation/authentication/sign up/sign_up.dart';
import '../../presentation/event_detailes/event_details.dart';

class RoutesManager {
  static const String signIn = '/sign in';
  static const String signUp = '/sign up';
  static const String mainLayout = '/main layout';
  static const String createEvent = '/create event screen';
  static const String locationScreen = '/location screen';
  static const String eventDetails = '/event details';
  static const String resetPassword = '/reset password';
  static const String splash = '/splash';

  static Route? router(RouteSettings settings) {
    switch (settings.name) {
      case signIn:
        return CupertinoPageRoute(builder: (context) => const SignIn());
      case signUp:
        return CupertinoPageRoute(builder: (context) => const SignUp());
      case mainLayout:
        return CupertinoPageRoute(builder: (context) => const MainLayout());
      case createEvent:
        return CupertinoPageRoute(
          settings: settings,
          builder:
              (context) =>
                  CreateEventScreen(event: settings.arguments as EventDM?),
        );
      case locationScreen:
        return CupertinoPageRoute(builder: (context) => const LocationScreen());
      case eventDetails:
        return CupertinoPageRoute(
          settings: settings,
          builder:
              (context) => EventDetails(event: settings.arguments as EventDM),
        );
      case resetPassword:
        return CupertinoPageRoute(builder: (context) => ResetPassword());
      case splash:
        return CupertinoPageRoute(builder: (context) => SplashScreen());
    }
    return null;
  }
}

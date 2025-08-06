import 'package:evently/provide/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'configuration/theme/theme_manager.dart';
import 'core/routes_manager/routes_manager.dart';
import 'l10n/app_localizations.dart';

class EventlyApp extends StatefulWidget {
  const EventlyApp({super.key});

  @override
  State<EventlyApp> createState() => _EventlyAppState();
}

class _EventlyAppState extends State<EventlyApp> {
  late ConfigProvider configProvider;

  @override
  Widget build(BuildContext context) {
    configProvider = Provider.of<ConfigProvider>(context);
    initiateConfiguration();
    return ScreenUtilInit(
      designSize: Size(393, 643.76),
      builder:
          (context, child) => MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateRoute: RoutesManager.router,
            initialRoute: RoutesManager.splash,
            theme: ThemeManager.light,
            darkTheme: ThemeManager.dark,
            themeMode: configProvider.currentTheme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale(configProvider.currentLang),
          ),
    );
  }

  void initiateConfiguration() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String lang = sharedPreferences.getString("lang") ?? "en";
    String theme = sharedPreferences.getString("theme") ?? "Light";
    configProvider.changeAppLang(lang);
    if (theme == "Dark") {
      configProvider.changeAppTheme(ThemeMode.dark);
    } else if (theme == "Light") {
      configProvider.changeAppTheme(ThemeMode.light);
    }
  }
}

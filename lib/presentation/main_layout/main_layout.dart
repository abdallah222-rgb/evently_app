import 'package:evently/core/resources/assets_manager.dart';
import 'package:evently/core/routes_manager/routes_manager.dart';
import 'package:evently/presentation/main_layout/tabs/favourite/favourite.dart';
import 'package:evently/presentation/main_layout/tabs/home/home.dart';
import 'package:evently/presentation/main_layout/tabs/maps/maps.dart';
import 'package:evently/presentation/main_layout/tabs/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../l10n/app_localizations.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;
  List<Widget> tabs = [Home(), Maps(), Favourite(), Profile()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, RoutesManager.createEvent);
        },
        child: Icon(Icons.add),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterDocked,
      extendBody: true,
      resizeToAvoidBottomInset: false,

      body: tabs[selectedIndex],

      bottomNavigationBar: buildBottomNavBar(),
    );
  }

  Widget buildBottomNavBar() {
    return BottomAppBar(
      notchMargin:4,

      child: BottomNavigationBar(

        currentIndex: selectedIndex,
        onTap: _onTapBottomNavBar,

        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(SvgManager.home),
            activeIcon: SvgPicture.asset(SvgManager.selectedHome),
            label: AppLocalizations.of(context)!.home,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(SvgManager.map),
            activeIcon: SvgPicture.asset(SvgManager.selectedMap),
            label: AppLocalizations.of(context)!.map,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(SvgManager.heart),
            activeIcon: SvgPicture.asset(SvgManager.selectedHeart),
            label: AppLocalizations.of(context)!.favourite,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(SvgManager.profile),
            activeIcon: SvgPicture.asset(SvgManager.selectedProfile),
            label: AppLocalizations.of(context)!.profile,
          ),
        ],
      ),
    );
  }

  void _onTapBottomNavBar(newIndex) {
    setState(() {
      selectedIndex = newIndex;
    });
  }
}

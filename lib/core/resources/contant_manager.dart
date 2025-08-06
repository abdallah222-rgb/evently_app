import 'package:evently/core/resources/assets_manager.dart';
import 'package:flutter/material.dart';

import '../../data/DM/categorydm.dart';

class ConstantManager {
  static const String weakPassword = "weak-password";
  static const String emailInUse = 'email-already-in-use';
  static List<CategoryDM> categories = [
    CategoryDM(id: "0", categoryName: "All", iconpath: Icons.grid_3x3),
    CategoryDM(
      id: "1",
      categoryName: "Sports",
      iconpath: Icons.sports_gymnastics_rounded,
    ),
    CategoryDM(id: "2", categoryName: "Birthday", iconpath: Icons.cake_rounded),
    CategoryDM(
      id: "3",
      categoryName: "Meetings",
      iconpath: Icons.laptop_mac_rounded,
    ),
    CategoryDM(id: "4", categoryName: "Gaming", iconpath: Icons.games_rounded),
    CategoryDM(
      id: "5",
      categoryName: "Eating",
      iconpath: Icons.fastfood_rounded,
    ),
    CategoryDM(
      id: "6",
      categoryName: "Holiday",
      iconpath: Icons.holiday_village_rounded,
    ),
    CategoryDM(
      id: "7",
      categoryName: "Exhibition",
      iconpath: Icons.water_drop_outlined,
    ),
    CategoryDM(
      id: "8",
      categoryName: "Work Shop",
      iconpath: Icons.workspaces_outlined,
    ),
  ];
  static List<CategoryDM> categoriesWithoutAll = [
    CategoryDM(
      id: "1",
      categoryName: "Sports",
      iconpath: Icons.sports_gymnastics_rounded,
      imagePath: ImagesManager.sports,
    ),
    CategoryDM(
      id: "2",
      categoryName: "Birthday",
      iconpath: Icons.cake_rounded,
      imagePath: ImagesManager.birthDay,
    ),
    CategoryDM(
      id: "3",
      categoryName: "Meetings",
      iconpath: Icons.laptop_mac_rounded,
      imagePath: ImagesManager.meeting,
    ),
    CategoryDM(
      id: "4",
      categoryName: "Gaming",
      iconpath: Icons.games_rounded,
      imagePath: ImagesManager.gaming,
    ),
    CategoryDM(
      id: "5",
      categoryName: "Eating",
      iconpath: Icons.fastfood_rounded,
      imagePath: ImagesManager.eating,
    ),
    CategoryDM(
      id: "6",
      categoryName: "Holiday",
      iconpath: Icons.holiday_village_rounded,
      imagePath: ImagesManager.holiday,
    ),
    CategoryDM(
      id: "7",
      categoryName: "Exhibition",
      iconpath: Icons.water_drop_outlined,
      imagePath: ImagesManager.exhibition,
    ),
    CategoryDM(
      id: "8",
      categoryName: "Work Shop",
      iconpath: Icons.workspaces_outlined,
      imagePath: ImagesManager.workShop,
    ),
  ];
}

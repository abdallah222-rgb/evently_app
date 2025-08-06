import 'package:flutter/material.dart';

class CategoryDM {
  final String id;

  final String categoryName;
  final String? imagePath;
  final IconData iconpath;

  CategoryDM({
    required this.id,
    required this.categoryName,
    this.imagePath,
    required this.iconpath,
  });
}

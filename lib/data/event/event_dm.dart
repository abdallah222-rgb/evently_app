import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/resources/contant_manager.dart';
import 'package:evently/data/DM/categorydm.dart';

class EventDM {
  String id;
  final CategoryDM category;
  final String title;
  final String description;
  final DateTime dateTime;
  final double? lat;

  final double? long;
  final String userId;

  EventDM({
    this.id = "",
    required this.category,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.userId,
    this.lat,
    this.long,
  });

  EventDM.fromJson(Map<String, dynamic> json)
    : this(
        id: json["id"],
        userId: json["userId"],
        title: json["title"],
        description: json["description"],
        category: ConstantManager.categoriesWithoutAll.firstWhere(
          (element) => element.id == json["categoryId"],
        ),
        dateTime: (json["dateTime"] as Timestamp).toDate(),
        lat: json["lat"] ?? 0,
        long: json["long"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "id": id,
    "title": title,
    "description": description,
    "categoryId": category.id,
    "dateTime": Timestamp.fromDate(dateTime),
    "lat": lat,
    "long": long,
  };
}

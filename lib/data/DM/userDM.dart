import 'dart:io';

class UserDM {
  static UserDM? currentUser;
  File? image;
  String id;
  String name;
  String email;
  List<String> favoriteEventsId;

  UserDM({
    required this.id,
    required this.name,
    required this.email,
    required this.favoriteEventsId,
    this.image,
  });

  UserDM.fromJson(Map<String, dynamic> json)
    : this(
        image: json["image"] != null ? File(json["image"]) : null,
        id: json["id"],
        name: json["name"],
        email: json["email"],
        favoriteEventsId:
            (json["favoriteEventsId"] as List<dynamic>)
                .map((e) => e.toString())
                .toList(),
      );

  Map<String, dynamic> toJson() => {
    "image": image?.path,
    "id": id,
    "name": name,
    "email": email,
    "favoriteEventsId": favoriteEventsId,
  };
}

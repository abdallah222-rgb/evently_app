import 'dart:io';
import 'package:evently/core/resources/dialog_utils.dart';
import 'package:evently/data/DM/userDM.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../provide/provider.dart';
import '../resources/assets_manager.dart';
import '../resources/colors_manager.dart';

class CustomProfileWidget extends StatefulWidget {
  const CustomProfileWidget({
    super.key,
    required this.name,
    required this.email,
  });

  final String name;
  final String email;

  @override
  State<CustomProfileWidget> createState() => _CustomProfileWidgetState();
}

class _CustomProfileWidgetState extends State<CustomProfileWidget> {
  late ConfigProvider configProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration.zero, () async {
      await checkUserImage();
    });
  }

  @override
  Widget build(BuildContext context) {
    configProvider = Provider.of<ConfigProvider>(context);

    return Container(
      alignment: Alignment.bottomCenter,
      width: double.infinity,
      height: 156.h,
      decoration: BoxDecoration(
        color: ColorsManager.blue,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(60.r)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          InkWell(
            onTap: () async {
              onUserImageTaped();
            },
            child: Padding(
              padding: REdgeInsets.only(top: 30.h, left: 10.w, right: 10.w),
              child:
                  UserDM.currentUser!.image == null
                      ? CircleAvatar(
                        radius: 66.r,
                        child: Image.asset(
                          ImagesManager.userImage,
                          color:
                              configProvider.isLight
                                  ? ColorsManager.white
                                  : ColorsManager.black10,
                        ),
                      )
                      : CircleAvatar(
                        radius: 66.r,
                        backgroundImage: FileImage(UserDM.currentUser!.image!),
                      ),
            ),
          ),
          Expanded(
            child: Padding(
              padding:
                  configProvider.currentLang == "en"
                      ? REdgeInsets.only(top: 44, right: 20)
                      : REdgeInsets.only(top: 44, left: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.name,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.white,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    widget.email,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  onUserImageTaped() async {
    if (UserDM.currentUser!.image != null) {
      DialogUtils.showMessageDialog(
        context,
        "Your Image",
        posButton: "Update",
        posAction: () async {
          ImagePicker picker = ImagePicker();
          var imageFile = await picker.pickImage(source: ImageSource.gallery);
          if (imageFile != null) {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            UserDM.currentUser!.image = File(imageFile.path);
            prefs.setString(
              "user_image_${UserDM.currentUser!.email}",
              UserDM.currentUser!.image!.path,
            );
            prefs.setBool("null image", false);
            Navigator.pop(context);
            setState(() {});
          }
        },
        negButton: "Delete ",
        negAction: () async {
          UserDM.currentUser!.image = null;
          SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.setString(
            "user_image_${UserDM.currentUser!.email}",
            "null image",
          );
          Navigator.pop(context);
          setState(() {});
        },
      );
    } else {
      ImagePicker picker = ImagePicker();
      var imageFile = await picker.pickImage(source: ImageSource.gallery);
      if (imageFile != null) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        UserDM.currentUser!.image = File(imageFile.path);
        prefs.setString(
          "user_image_${UserDM.currentUser!.email}",
          UserDM.currentUser!.image!.path,
        );
      }
      setState(() {});
    }
  }

  checkUserImage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? userImagePath = await prefs.getString(
      "user_image_${UserDM.currentUser!.email}",
    );
    if (userImagePath == "null image") {
      UserDM.currentUser!.image = null;
      setState(() {});
    } else {
      UserDM.currentUser!.image = File(userImagePath!);
      setState(() {});
    }
  }
}

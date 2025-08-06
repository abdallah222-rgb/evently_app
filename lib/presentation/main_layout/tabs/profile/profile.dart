import 'dart:developer';
import 'package:evently/core/resources/colors_manager.dart';
import 'package:evently/core/resources/dialog_utils.dart';
import 'package:evently/core/routes_manager/routes_manager.dart';
import 'package:evently/core/widgets/custom_drop_menu.dart';
import 'package:evently/core/widgets/custom_profile_widget.dart';
import 'package:evently/data/DM/userDM.dart';
import 'package:evently/provide/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import '../../../../l10n/app_localizations.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  FileImage? image;
  late ConfigProvider configProvider;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    configProvider = Provider.of<ConfigProvider>(context,listen: false);

  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomProfileWidget(
          name: UserDM.currentUser!.name,
          email: UserDM.currentUser!.email,
        ),
        SizedBox(height: 12.h),
        Padding(
          padding: REdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                AppLocalizations.of(context)!.language,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20.sp,
                  color: ColorsManager.black,
                ),
              ),

              SizedBox(height: 14.h),

              CustomDropMenu(
                labelVeiw: configProvider.isEnglish ? 'English' : 'عربي',
                listVeiw: ['English', 'عربي'],
                onChange: getSelectedLang,
              ),

              SizedBox(height: 14.h),

              Text(
                AppLocalizations.of(context)!.theme,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20.sp,
                  color: ColorsManager.black,
                ),
              ),

              SizedBox(height: 14.h),

              CustomDropMenu(
                labelVeiw:
                    configProvider.isLight
                        ? AppLocalizations.of(context)!.light
                        : AppLocalizations.of(context)!.dark,
                listVeiw: [
                  AppLocalizations.of(context)!.light,
                  AppLocalizations.of(context)!.dark,
                ],
                onChange: getSelectedTheme,
              ),

              SizedBox(height: 156.h),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  iconSize: 24,
                  minimumSize: Size(double.infinity, 45.h),
                  backgroundColor: ColorsManager.red,
                  foregroundColor: ColorsManager.white,
                  textStyle: GoogleFonts.inter(
                    fontWeight: FontWeight.normal,
                    fontSize: 20,
                    color: ColorsManager.white,
                  ),
                  iconColor: ColorsManager.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  padding: REdgeInsets.all(16),
                ),

                onPressed: _signOut,
                child: Row(
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 8.w),
                    Text(AppLocalizations.of(context)!.logout),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void getSelectedLang(String? newLang) {
    String langController = newLang == 'English' ? "en" : 'ar';
    configProvider.changeAppLang(langController);
  }

  void getSelectedTheme(String? newTheme) async {
    ThemeMode themeController =
        newTheme == AppLocalizations.of(context)!.light
            ? ThemeMode.light
            : ThemeMode.dark;
    configProvider.changeAppTheme(themeController);
  }

  Future<void> _signOut() async {
    DialogUtils.showMessageDialog(
      context,
      AppLocalizations.of(context)!.are_you_sure_to_log_out,
      posButton: AppLocalizations.of(context)!.yes,
      posAction: () async {
        await FirebaseAuth.instance.signOut();
        await GoogleSignIn().signOut();
        log("${UserDM.currentUser!.favoriteEventsId.length}");
        UserDM.currentUser = null;
        Navigator.pushReplacementNamed(context, RoutesManager.signIn);
      },
      negButton: AppLocalizations.of(context)!.no,
      negAction: () {
        DialogUtils.hideDialog(context);
      },
    );
  }
}

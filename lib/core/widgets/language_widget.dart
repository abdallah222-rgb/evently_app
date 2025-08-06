import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/core/resources/assets_manager.dart';
import 'package:evently/provide/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../resources/colors_manager.dart';

class LanguageWidget extends StatefulWidget {
  @override
  State<LanguageWidget> createState() => _LanguageSwitcherState();
}

class _LanguageSwitcherState extends State<LanguageWidget> {
  late ConfigProvider configProvider;
  String selectedLang = 'en';

  @override
  Widget build(BuildContext context) {
    configProvider = Provider.of<ConfigProvider>(context);
    selectedLang = configProvider.currentLang;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedToggleSwitch<String>.rolling(
          fittingMode: FittingMode.preventHorizontalOverlapping,
          padding: REdgeInsets.all(1),
          current: selectedLang,
          values: ['ar', 'en'],

          height: 30.h,
          spacing: 12.w,
          textDirection: TextDirection.rtl,

          onChanged: (lang) {
            configProvider.changeAppLang(lang);

            setState(() => selectedLang = lang);
          },
          iconList: [
            SvgPicture.asset(SvgManager.egypt, height: 24.h),

            SvgPicture.asset(
              SvgManager.america,
              fit: BoxFit.cover,
              height: 24.h,
            ),
          ],

          style: ToggleStyle(
            backgroundColor: Colors.transparent,
            borderColor: ColorsManager.blue,
            indicatorColor: Colors.transparent,
            borderRadius: BorderRadius.circular(30.r),
            indicatorBorder: Border.all(color: ColorsManager.blue, width: 2),
          ),
        ),
      ],
    );
  }
}

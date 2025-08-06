import 'package:evently/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/colors_manager.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: REdgeInsets.only(right: 8, left: 34),
            child: Container(
              width: double.infinity,

              height: 1.h,
              color: ColorsManager.blue,
            ),
          ),
        ),
        Text(
          AppLocalizations.of(context)!.or,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
            color: ColorsManager.blue,
          ),
        ),
        Expanded(
          child: Padding(
            padding: REdgeInsets.only(right: 34, left: 8),
            child: Container(
              width: double.infinity,

              height: 1.h,
              color: ColorsManager.blue,
            ),
          ),
        ),
      ],
    );
  }
}

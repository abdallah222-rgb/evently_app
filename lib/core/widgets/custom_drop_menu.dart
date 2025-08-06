import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../resources/colors_manager.dart';

class CustomDropMenu extends StatelessWidget {
  CustomDropMenu({
    super.key,
    required this.labelVeiw,
    required this.listVeiw,
    required this.onChange,
  });

  final String labelVeiw;
  final List<String> listVeiw;
  final void Function(String?) onChange;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: ColorsManager.blue, width: 1.w),
      ),
      child: Row(
        children: [
          Text(
            labelVeiw,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: ColorsManager.blue,
            ),
          ),
          Spacer(),
          DropdownButton<String>(
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w500,
              fontSize: 18.sp,
              color: ColorsManager.blue,
            ),
            underline: Container(),
            iconEnabledColor: ColorsManager.blue,
            items:
                listVeiw.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
            onChanged: onChange,
          ),
        ],
      ),
    );
  }
}

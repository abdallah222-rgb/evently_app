import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../resources/colors_manager.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    this.alignment,
    required this.text,
    required this.onPress,
  });

  final Alignment? alignment;
  final String text;
  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        textStyle: GoogleFonts.inter(
          color: ColorsManager.blue,
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic,
          decoration: TextDecoration.underline,
        ),

        alignment: alignment,
      ),
      onPressed: onPress,
      child: Text(text),
    );
  }
}

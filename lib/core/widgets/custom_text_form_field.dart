import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';


class CustomTextFormField extends StatelessWidget {
  CustomTextFormField({
    super.key,
    required this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.onPress,
    this.isSecure = false,
    this.keyboardType,
    this.maxLines = 1,
    this.controller,
    this.validator,
  });

  final String labelText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onPress;
  final bool isSecure;
  final TextInputType? keyboardType;
  final int? maxLines;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,

      controller: controller,
      cursorColor: Theme.of(context).colorScheme.secondary,
      style: GoogleFonts.inter(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: Theme.of(context).colorScheme.secondary,
      ),
      maxLines: maxLines,
      keyboardType: keyboardType,
      obscureText: isSecure,
      decoration: InputDecoration(
        labelText: labelText,
        suffixIcon:
            suffixIcon != null
                ? IconButton(
                  onPressed: onPress,
                  icon: Icon(suffixIcon),
                  color: Theme.of(context).colorScheme.secondary,
                )
                : null,
        prefixIcon:
            prefixIcon != null
                ? Icon(
                  prefixIcon,
                  color: Theme.of(context).colorScheme.secondary,
                )
                : null,
      ),
    );
  }
}

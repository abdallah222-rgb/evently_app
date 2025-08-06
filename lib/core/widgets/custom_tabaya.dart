import 'package:evently/data/DM/categorydm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../l10n/app_localizations.dart';

class CustomTabaya extends StatefulWidget {
  const CustomTabaya({
    super.key,
    required this.categoryDM,
    required this.isSelected,
    required this.selectedBackground,
    required this.unSelectedBackground,
    required this.selectedLabel,
    required this.unSelectedLabel,
    required this.borderColor,
  });

  final CategoryDM categoryDM;
  final bool isSelected;
  final Color selectedBackground;
  final Color unSelectedBackground;
  final Color selectedLabel;
  final Color unSelectedLabel;
  final Color borderColor;

  @override
  State<CustomTabaya> createState() => _CustomTabayaState();
}

class _CustomTabayaState extends State<CustomTabaya> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(46.r),
        color:
            widget.isSelected
                ? widget.selectedBackground
                : widget.unSelectedBackground,
        border: Border.all(color: widget.borderColor),
      ),
      child: Row(
        children: [
          Icon(
            widget.categoryDM.iconpath,
            color:
                widget.isSelected
                    ? widget.selectedLabel
                    : widget.unSelectedLabel,
          ),
          SizedBox(width: 10.w),
          Text(
            selectCategoryName(widget.categoryDM.categoryName),
            style: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color:
                  widget.isSelected
                      ? widget.selectedLabel
                      : widget.unSelectedLabel,
            ),
          ),
        ],
      ),
    );
  }

  String selectCategoryName(String categoryName) {
    switch (categoryName) {
      case "Sports" || "رياضة":
        return AppLocalizations.of(context)!.sports;
      case "Birthday" || "عيد ميلاد":
        return AppLocalizations.of(context)!.birthday;
      case "Meetings" || "اجتماعات":
        return AppLocalizations.of(context)!.meetings;
      case "Holiday" || "عطلة":
        return AppLocalizations.of(context)!.holiday;
      case "Gaming" || "ألعاب":
        return AppLocalizations.of(context)!.gaming;
      case "Eating" || "تناول الطعام":
        return AppLocalizations.of(context)!.eating;
      case "Exhibition" || "معرض":
        return AppLocalizations.of(context)!.exhibition;
      case "Book Club" || "نادي الكتب":
        return AppLocalizations.of(context)!.book_club;
      case "Work Shop" || "ورشة عمل":
        return AppLocalizations.of(context)!.workshop;
      case "All" || "الكل":
        return AppLocalizations.of(context)!.all;
    }
    return categoryName;
  }
}

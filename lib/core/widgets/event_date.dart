import 'package:evently/core/extensions/date_extension.dart';
import 'package:evently/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EventDate extends StatelessWidget {
  const EventDate({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      color: ColorsManager.light,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              date.day.toString(),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              date.getMonth,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontSize: 16.sp),
            ),
          ],
        ),
      ),
    );
  }
}

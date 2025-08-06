import 'package:evently/core/resources/assets_manager.dart';
import 'package:evently/core/resources/colors_manager.dart';
import 'package:evently/core/widgets/event_date.dart';
import 'package:evently/core/widgets/event_title.dart';
import 'package:evently/data/event/event_dm.dart';
import 'package:evently/provide/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CustomEvent extends StatefulWidget {
  const CustomEvent({super.key, required this.event, required this.isFavorite});

  final EventDM event;
  final bool isFavorite;

  @override
  State<CustomEvent> createState() => _CustomEventState();
}

class _CustomEventState extends State<CustomEvent> {
  late ConfigProvider configProvider;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    configProvider = Provider.of<ConfigProvider>(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.all(8),
      height: 210.h,
      decoration: BoxDecoration(
        border: Border.all(width: 2.w, color: ColorsManager.blue),
        borderRadius: BorderRadius.circular(16.r),
        image: DecorationImage(
          image: AssetImage(
            widget.event.category.imagePath ?? ImagesManager.sports,
          ),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EventDate(date: widget.event.dateTime),
          Spacer(),
          EventTitle(event: widget.event, isFavorite: widget.isFavorite),
        ],
      ),
    );
  }
}

import 'package:evently/core/resources/colors_manager.dart';
import 'package:evently/data/event/event_dm.dart';
import 'package:evently/data/firebase_service/firebase_service.dart';
import 'package:evently/provide/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class EventTitle extends StatefulWidget {
  const EventTitle({super.key, required this.event, required this.isFavorite});

  final EventDM event;
  final bool isFavorite;

  @override
  State<EventTitle> createState() => _EventTitleState();
}

class _EventTitleState extends State<EventTitle> {
  late ConfigProvider configProvider;
  late bool isFavorite = widget.isFavorite;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    configProvider = Provider.of<ConfigProvider>(context);
  }

  @override
  Widget build(BuildContext context) {
    isFavorite = configProvider.favEvents.any((e) => e.id == widget.event.id);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      color: ColorsManager.light,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 6,
              child: Text(
                widget.event.title,
                style: Theme.of(context).textTheme.bodyLarge,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              flex: 1,
              child: IconButton(
                onPressed: _changeEventLike,
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: ColorsManager.black10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _changeEventLike() async {
    setState(() {
      isFavorite = !isFavorite;
    });
    if (isFavorite) {
      await FirebaseServices.addFavoriteEvent(widget.event.id);
      configProvider.updateFavEvents();
    } else {
      await FirebaseServices.removeFavoriteEvent(widget.event.id);
      configProvider.updateFavEvents();
    }
    setState(() {});
  }
}

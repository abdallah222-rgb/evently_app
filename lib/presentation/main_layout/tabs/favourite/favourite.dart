import 'package:evently/core/resources/colors_manager.dart';
import 'package:evently/core/routes_manager/routes_manager.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provide/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/custom_event.dart';
import '../../../../data/event/event_dm.dart';

class Favourite extends StatefulWidget {
  const Favourite({super.key});

  @override
  State<Favourite> createState() => _FavouriteState();
}

class _FavouriteState extends State<Favourite> {
  List<EventDM> searchedEvents = [];
  bool isEventsLoading = true;
  bool isSearching = false;
  late ConfigProvider configProvider;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    configProvider = Provider.of<ConfigProvider>(context);
    getFavEvents();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: REdgeInsets.all(16.0),
          child: Column(
            children: [
              TextFormField(
                onChanged: (value) {
                  getSearchedEvents(value);
                },
                style: GoogleFonts.inter(
                  color: ColorsManager.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                ),

                decoration: InputDecoration(
                  hintText: AppLocalizations.of(context)!.search_for_event,
                  hintStyle: GoogleFonts.inter(
                    color: ColorsManager.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: ColorsManager.blue,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    borderSide: BorderSide(
                      color: ColorsManager.blue,
                      width: 1.w,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    borderSide: BorderSide(
                      color: ColorsManager.blue,
                      width: 1.w,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    borderSide: BorderSide(
                      color: ColorsManager.blue,
                      width: 1.w,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    borderSide: BorderSide(
                      color: ColorsManager.red,
                      width: 1.w,
                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    borderSide: BorderSide(
                      color: ColorsManager.red,
                      width: 1.w,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.h),

              Expanded(
                child:
                    isEventsLoading
                        ? const Center(child: CircularProgressIndicator())
                        : searchedEvents.isEmpty
                        ? Text(
                          AppLocalizations.of(
                            context,
                          )!.there_is_no_favourite_events,
                          style: Theme.of(context).textTheme.bodySmall,
                        )
                        : ListView.builder(
                          itemCount: searchedEvents.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  RoutesManager.eventDetails,
                                  arguments: searchedEvents[index],
                                );
                              },
                              child: CustomEvent(
                                isFavorite: searchedEvents.any(
                                  (e) =>
                                      e.id == configProvider.favEvents[index],
                                ),

                                event: searchedEvents[index],
                              ),
                            );
                          },
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  getFavEvents() async {
    if (isSearching) return;
    configProvider.updateFavEvents();
    searchedEvents = configProvider.favEvents;
    isEventsLoading = false;

    setState(() {});
  }

  getSearchedEvents(String searchKey) {
    if (searchKey.trim().isEmpty) {
      isSearching = false;
      searchedEvents = configProvider.favEvents;
      setState(() {});
    } else {
      isSearching = true;
      searchedEvents =
          configProvider.favEvents
              .where(
                (event) =>
                    event.title.toLowerCase().contains(
                      searchKey.toLowerCase(),
                    ) ||
                    event.description.toLowerCase().contains(
                      searchKey.toLowerCase(),
                    ),
              )
              .toList();
      setState(() {});
    }
    setState(() {});
  }
}

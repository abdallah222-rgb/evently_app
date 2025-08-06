import 'package:flutter/material.dart';
import '../../data/DM/categorydm.dart';
import 'custom_tabaya.dart';

class CustomTabBar extends StatefulWidget {
  const CustomTabBar({
    super.key,
    required this.categories,
    required this.selectedBackground,
    required this.unSelectedBackground,
    required this.selectedLabel,
    required this.unSelectedLabel,
    required this.borderColor,
    this.onCategoryTabClicked,
    this.initiatedIndex = 0,
  });

  final List<CategoryDM> categories;
  final Color selectedBackground;
  final Color unSelectedBackground;
  final Color selectedLabel;
  final Color unSelectedLabel;
  final Color borderColor;
  final int initiatedIndex;
  final void Function(CategoryDM)? onCategoryTabClicked;

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  int selectedIndex = 0;

  @override
  void initState() {
    // TODO: implement initState
    selectedIndex = widget.initiatedIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.categories.length,

      child: TabBar(
        tabAlignment: TabAlignment.start,
        onTap: (newIndex) {
          widget.onCategoryTabClicked!(widget.categories[newIndex]);
          selectedIndex = newIndex;
          setState(() {});
        },
        isScrollable: true,
        indicatorColor: Colors.transparent,
        tabs:
            widget.categories
                .map(
                  (category) => CustomTabaya(
                    categoryDM: category,
                    isSelected:
                        widget.categories.indexOf(category) == selectedIndex,
                    selectedBackground: widget.selectedBackground,
                    unSelectedBackground: widget.unSelectedBackground,
                    selectedLabel: widget.selectedLabel,
                    unSelectedLabel: widget.unSelectedLabel,
                    borderColor: widget.borderColor,
                  ),
                )
                .toList(),
      ),
    );
  }
}

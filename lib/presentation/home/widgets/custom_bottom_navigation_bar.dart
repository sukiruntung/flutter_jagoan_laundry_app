import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import '../model/navigation_item_data.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final List<NavigationItemData> items;
  final Function(int) onTap;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      onTap: onTap,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.grey,
      backgroundColor: AppColors.white,
      elevation: 8,
      items: items.map((item) {
        final index = items.indexOf(item);
        final isSelected = index == currentIndex;

        return BottomNavigationBarItem(
          icon: SvgPicture.asset(
            item.iconPath,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(
              isSelected ? AppColors.primary : AppColors.grey,
              BlendMode.srcIn,
            ),
          ),
          label: item.label,
        );
      }).toList(),
    );
  }
}

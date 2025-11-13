import 'package:flutter/material.dart';
import 'package:flutter_jagoan_laundry_app/core/components/spaces.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import '../model/menu_item_data.dart';

class MenuItemCard extends StatelessWidget {
  final MenuItemData item;

  const MenuItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: item.onTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.16),
                spreadRadius: 4,
                blurRadius: 20,
                offset: const Offset(3, 3),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: 57,
                height: 57,
                decoration: BoxDecoration(
                  color:
                      item.backgroundColor ??
                      const Color(0xff90D3C5).withValues(alpha: 0.74),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Image.asset(
                    item.iconPath,
                    width: 24,
                    height: 24,
                    color: item.iconColor ?? AppColors.primary,
                  ),
                ),
              ),
              const SpaceHeight(7),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff000000),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../constants/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final Color? backgroundColor;
  final Color? titleColor;
  final Color? backIconColor;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.onBackPressed,
    this.backgroundColor,
    this.titleColor,
    this.backIconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0xff000000).withOpacity(0.08),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, 13), // Shadow ke bawah
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SafeArea(
        child: Container(
          height: 56,

          child: Stack(
            children: [
              // Back Button - positioned absolute left
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios,
                    color: backIconColor ?? AppColors.primary,
                    size: 20,
                  ),
                  onPressed: onBackPressed ?? () => Navigator.pop(context),
                ),
              ),

              // Title - centered absolutely
              Center(
                child: Text(
                  title,
                  style: TextStyle(
                    color: titleColor ?? AppColors.primary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}

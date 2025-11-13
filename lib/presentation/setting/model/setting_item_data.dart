import 'dart:ui';

import 'package:flutter/material.dart';

class SettingsItemData {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  SettingsItemData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
}
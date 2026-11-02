import 'package:flutter/material.dart';

class HomeTaskItem {
  final String id;
  final String title;
  final String badge;
  final String description;
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;
  final Color badgeBackgroundColor;
  final Color badgeTextColor;

  const HomeTaskItem({
    required this.id,
    required this.title,
    required this.badge,
    required this.description,
    required this.icon,
    required this.iconColor,
    required this.iconBackgroundColor,
    required this.badgeBackgroundColor,
    required this.badgeTextColor,
  });
}

class HomeQuickAccessItem {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;

  const HomeQuickAccessItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.iconBackgroundColor,
  });
}


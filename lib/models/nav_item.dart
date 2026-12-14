import 'package:flutter/material.dart';

/// Represents the top-level destinations accessible from the burger menu.
enum NavSection {
  home(
    label: 'Home',
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
  ),
  profile(
    label: 'Profile',
    icon: Icons.person_outline,
    selectedIcon: Icons.person,
  ),
  about(
    label: 'About',
    icon: Icons.info_outline,
    selectedIcon: Icons.info,
  ),
  settings(
    label: 'Settings',
    icon: Icons.settings_outlined,
    selectedIcon: Icons.settings,
  ),
  faq(
    label: 'FAQ',
    icon: Icons.help_outline,
    selectedIcon: Icons.help,
  );

  const NavSection({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

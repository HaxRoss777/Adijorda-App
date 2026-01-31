import 'package:adijorda/src/utils/app_colors.dart';
import 'package:adijorda/src/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class DrawerItem extends StatelessWidget {
  final String title;
  final IconData icon;
  const DrawerItem({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title, style: FontStyles.small),
      leading: Icon(icon, color: AppColors.primary),
    );
  }
}

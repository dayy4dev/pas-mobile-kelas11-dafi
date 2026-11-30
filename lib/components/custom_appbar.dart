import 'package:dafi_23/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;

  const CustomAppbar({
    super.key,
    required this.title,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      actions: actions,
      foregroundColor: Colors.white,
      backgroundColor: AppTheme.charcoal,
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(height: 1, color: Color(0xFF3A3530)),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
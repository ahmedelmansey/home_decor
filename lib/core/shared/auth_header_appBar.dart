import 'package:flutter/material.dart';

class AuthHeaderAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;

  const AuthHeaderAppbar({
    super.key,
    required this.title,
    this.showBackButton = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      title: Text(
        title,
        style: const TextStyle(
          color: Color(0xFFF4B5A4),
          fontWeight: FontWeight.w600,
          fontSize: 20,
        ),
      ),
      leading: showBackButton && canPop
          ? IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(Icons.arrow_back, color: Color(0xFF4B4544)),
            )
          : null,
    );
  }
}

import 'package:flutter/material.dart';

class CustomElevatedButtonWidget extends StatelessWidget {
  final String title;

  final VoidCallback? onPressed;

  const CustomElevatedButtonWidget({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      width: 190,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Color(0xFFCC7861),
          backgroundColor: Color(0xFFF4B5A4),
          elevation: 0,
        ),
        onPressed:onPressed,
        child: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
      ),
    );
  }
}

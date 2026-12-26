import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SocialCircleButton extends StatelessWidget {
  final VoidCallback onTap;
  final String path;

  const SocialCircleButton({
    super.key,
    required this.onTap,
    required this.path,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: CircleBorder(),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFFFFFFFF),
          border: Border.all(color: Color(0xFF4B4544), width: 1),
        ),
        alignment: Alignment.center,
        child: SvgPicture.asset(path),
      ),
    );
  }
}

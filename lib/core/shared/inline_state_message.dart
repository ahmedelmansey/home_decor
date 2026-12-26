import 'package:flutter/material.dart';

class InlineStateMessage extends StatelessWidget {
  final String message;
  final bool isError;

  const InlineStateMessage({
    super.key,
    required this.message,
    required this.isError,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isError ? Color(0xFFFDECEC) : Color(0xFFEAF7EE);
    final borderColor = isError ? Color(0xFFE57373) : Color(0xFF66BB6A);
    final textColor = isError ? Color(0xFFB71C1C) : Color(0xFF1B5E20);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isError ? Icons.error_outline : Icons.check_circle_outline,
            color: textColor,
            size: 20,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: textColor,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

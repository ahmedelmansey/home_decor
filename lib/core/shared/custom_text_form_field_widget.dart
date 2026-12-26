import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomTextFormField extends StatefulWidget {
  final TextEditingController controller;
  final String title;
  final String hintText;
  final Function(String?)? validator;
  final TextInputType textInputType;
  final int? maxLines;
  final Widget? suffix;
  final bool obscureText;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.title,
    this.validator,
    this.maxLines = 1,
    required this.hintText,
    this.obscureText = false,
    this.suffix,
    this.textInputType = TextInputType.text,
  });

  @override
  State<CustomTextFormField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<CustomTextFormField> {
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: TextStyle(
            color: Color(0xFF363130),
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          cursorColor: Color(0xFF000000),
          maxLines: widget.maxLines,
          controller: widget.controller,
          obscureText: widget.obscureText && !_isVisible,
          validator: widget.validator != null
              ? (String? value) => widget.validator!(value!)
              : null,
          style: TextStyle(
            color: Color(0xFF111111),
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: TextStyle(
              color: Color(0xFFDCBEB6),
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: Color(0xFFF4B5A4), width: 1.2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: Colors.redAccent, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: Colors.redAccent, width: 1.2),
            ),
            filled: true,
            fillColor: Color(0xFFFAF0E6),
            contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            suffixIcon: widget.obscureText
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        _isVisible = !_isVisible;
                      });
                    },
                    icon: _isVisible
                        ? Icon(
                            Icons.visibility_rounded,
                            size: 30,
                            color: Color(0xFFCC7861),
                          )
                        : SvgPicture.asset("assets/images/eye.svg"),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}

import 'package:face_book_c14/core/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  CustomTextFormField({
    super.key,
    required this.hintText,
    this.isPassword = false,
  });
  final String hintText;
  bool? isPassword;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'invalid text ';
        } else if (value.length < 6) {
          return 'text is too short';
        }

        return null;
      },
      obscureText: ((widget.isPassword ?? false) && isVisible),
      decoration: InputDecoration(
          suffixIcon: widget.isPassword ?? false
              ? InkWell(
                  onTap: () {
                    isVisible = !isVisible;
                    setState(() {});
                  },
                  child: Icon(
                    isVisible ? Icons.visibility_off : Icons.visibility,
                  ),
                )
              : null,
          hintText: widget.hintText,
          hintStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          fillColor: AppColor.blue.withOpacity(0.1),
          filled: true,
          border: OutlineInputBorder(),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Color(0xff898F9C),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Color(0xff898F9C),
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
          )),
    );
  }
}

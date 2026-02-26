import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppInputField extends StatelessWidget {
  final String? label;
  final String? hint;
  final IconData? iconLeft;
  final IconData? iconRight;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final int maxLines;
  final int minLines;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool obscureText;
  final VoidCallback? onIconRightPressed;

  const AppInputField({
    Key? key,
    this.label,
    this.hint,
    this.iconLeft,
    this.iconRight,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.minLines = 1,
    this.validator,
    this.onChanged,
    this.obscureText = false,
    this.onIconRightPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: obscureText ? 1 : maxLines,
      minLines: minLines,
      obscureText: obscureText,
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: iconLeft != null ? Icon(iconLeft) : null,
        suffixIcon: iconRight != null
            ? IconButton(
                icon: Icon(iconRight),
                onPressed: onIconRightPressed,
              )
            : null,
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../theme/design_tokens.dart';

class AppPhoneNumberField extends StatelessWidget {
  const AppPhoneNumberField({
    required this.controller,
    this.validator,
    this.hintText = '90 123 45 67',
    this.prefixText = '+998  ',
    this.suffixIcon,
    this.textInputAction,
    super.key,
  });

  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final String hintText;
  final String prefixText;
  final Widget? suffixIcon;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    const sharedPhoneTextStyle = TextStyle(
      fontSize: 16,
      // fontWeight: FontWeight.w500,
      color: AppColors.gray400,
    );

    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.phone,
      textInputAction: textInputAction,
      style: sharedPhoneTextStyle,
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        hintText: hintText,
        prefixText: prefixText,
        prefixStyle: sharedPhoneTextStyle,
        suffixIcon:
            suffixIcon ??
            const Icon(Icons.phonelink_ring_outlined, color: AppColors.gray400),
      ),
      validator: validator,
    );
  }
}

class AppPasswordField extends StatefulWidget {
  const AppPasswordField({
    required this.controller,
    this.validator,
    this.hintText = '••••••••',
    this.textInputAction,
    super.key,
  });

  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final String hintText;
  final TextInputAction? textInputAction;

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscureText,
      textInputAction: widget.textInputAction,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.gray500,
      ),
      decoration: InputDecoration(
        hintText: widget.hintText,
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
          icon: Icon(
            _obscureText
                ? Icons.remove_red_eye_outlined
                : Icons.visibility_off_outlined,
            color: AppColors.gray400,
          ),
        ),
      ),
      validator: widget.validator,
    );
  }
}

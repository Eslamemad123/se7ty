// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart' show TextStyles;

// ignore: must_be_immutable
class MainTextFormField extends StatefulWidget {
  MainTextFormField({
    super.key,
    this.controller,
    this.textFormFieldText,
    this.maxTextLines = 1,
    this.hint,
    this.validator,
    this.ispassword = false,
    this.colorFill,
    this.label,
    this.prefixIcon,
    this.sufixIcon,
    this.textColor,
    this.keyboardType,
    this.readOnly,
    this.initialValue,
  });
  bool ispassword = false;
  String? Function(String?)? validator;
  int maxTextLines;
  String? textFormFieldText;
  final TextEditingController? controller;
  final Color? colorFill;
  final String? label;
  final String? hint;
  final bool? readOnly;
  final String? prefixIcon;
  final String? sufixIcon;
  final Color? textColor;
  final TextInputType? keyboardType;
  final String? initialValue;

  @override
  State<MainTextFormField> createState() => _MainTextFormFieldState();
}

class _MainTextFormFieldState extends State<MainTextFormField> {
  bool isObsecure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.ispassword && isObsecure,
      validator: widget.validator,
      controller: widget.controller,
      maxLines: widget.maxTextLines,
      style: TextStyles.title,
      readOnly: widget.readOnly ?? false,
      initialValue: widget.initialValue,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: AppColors.light),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: AppColors.greenColor),
        ),
        label: Text(widget.label ?? "", style: TextStyles.small),
        filled: true,
        fillColor: widget.colorFill ?? AppColors.greyTextForm,
        suffixIcon: widget.ispassword
            ? Transform.flip(
                flipY: true,
                child: IconButton(
                  icon: Icon(
                    isObsecure ? Icons.visibility : Icons.visibility_off,
                    color: Color(0xffB1B5C4),
                  ),
                  onPressed: () {
                    setState(() {
                      isObsecure = !isObsecure;
                    });
                  },
                ),
              )
            : null,
        prefixIconConstraints: BoxConstraints(maxHeight: 35, maxWidth: 35),
        prefixIcon: (widget.prefixIcon != null)
            ? Padding(
                padding: const EdgeInsets.only(left: 8, right: 5),
                child: SvgPicture.asset(
                  widget.prefixIcon ?? '',
                  colorFilter: ColorFilter.mode(
                    AppColors.primaryBlueColor,
                    BlendMode.srcIn,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}

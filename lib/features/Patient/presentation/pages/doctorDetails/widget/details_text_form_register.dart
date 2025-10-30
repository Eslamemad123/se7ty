import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:se7ty/components/inputs/main_text_form_field.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';

class detailsTextFormRegister extends StatelessWidget {
  detailsTextFormRegister({
    super.key,
    required this.text,
    required this.subText,
    required this.controller,
    this.maxLine,
  });
  String text;
  String subText;
  int? maxLine;
  TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: TextStyles.body.copyWith(color: AppColors.blackColor),
        ),
        Gap(10),
        MainTextFormField(
          colorFill: AppColors.light,
          controller: controller,
          label: subText,
          maxTextLines: maxLine ?? 1,
        ),
        Gap(15),
      ],
    );
  }
}

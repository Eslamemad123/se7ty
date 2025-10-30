import 'package:flutter/material.dart';
import 'package:se7ty/components/inputs/main_text_form_field.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_bloc.dart';

// ignore: must_be_immutable
class Address extends StatelessWidget {
   Address({
    super.key,
    required this.bloc,
  });
  AuthBloc bloc;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 8.0),
          child: Divider(),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Text(
                'عنوان العيادة',
                style: TextStyles.body.copyWith(
                  color: AppColors.darkGreyColor,
                ),
              ),
            ],
          ),
        ),
        MainTextFormField(
          ispassword: false,
          controller: bloc.addressController,
          label: 'ادخل عنوان العيادة',
          validator: (value) {
            if (value!.isEmpty) {
              return 'من فضلك ادخل عنوان العيادة';
            } else {
              return null;
            }
          },
        ),
      ],
    );
  }
}

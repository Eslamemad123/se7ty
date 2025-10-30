import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_bloc.dart';

// ignore: must_be_immutable
class PhoneNumber extends StatelessWidget {
  PhoneNumber({super.key, required this.bloc});
  AuthBloc bloc;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Text(
                'رقم الهاتف 1',
                style: TextStyles.body.copyWith(color: AppColors.darkGreyColor),
              ),
            ],
          ),
        ),
        TextFormField(
          controller: bloc.phone1Controller,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.deny(' '),
            LengthLimitingTextInputFormatter(11),
            FilteringTextInputFormatter.digitsOnly,
          ],
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.greyTextForm,
            hint: Text(
              '+20xxxxxxxxxx',
              style: TextStyles.small.copyWith(color: AppColors.darkGreyColor),
            ),
          ),

          validator: (value) {
            if (value!.isEmpty) {
              return 'من فضلك ادخل الرقم';
            } else {
              return null;
            }
          },
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Text(
                'رقم الهاتف 2 (اختياري)',
                style: TextStyles.body.copyWith(color: AppColors.darkGreyColor),
              ),
            ],
          ),
        ),
        TextFormField(
          controller: bloc.phone2Controller,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.deny(' '),
            LengthLimitingTextInputFormatter(11),
            FilteringTextInputFormatter.digitsOnly,
          ],
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.greyTextForm,
            hint: Text(
              '+20xxxxxxxxxx',
              style: TextStyles.small.copyWith(color: AppColors.darkGreyColor),
            ),
          ),

          validator: (value) {
            if (value!.isEmpty) {
              return 'من فضلك ادخل الرقم';
            } else {
              return null;
            }
          },
        ),
      ],
    );
  }
}

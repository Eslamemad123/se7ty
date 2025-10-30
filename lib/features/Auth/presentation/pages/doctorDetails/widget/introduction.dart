import 'package:flutter/material.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_bloc.dart';

// ignore: must_be_immutable
class Introduction extends StatelessWidget {
   Introduction({
    super.key,
    required this.bloc,
  });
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
                'نبذة تعريفية',
                style: TextStyles.body.copyWith(
                  color: AppColors.darkGreyColor,
                ),
              ),
            ],
          ),
        ),
        TextFormField(
          controller: bloc.bioController,
          maxLines: 4,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.greyTextForm,
            hint: Text(
              'سجل المعلومات الطبية العامة مثل تعليمك الأكاديمي وخبراتك السابقة...',
              style: TextStyles.small.copyWith(
                color: AppColors.darkGreyColor,
              ),
            ),
          ),
        
          validator: (value) {
            if (value!.isEmpty) {
              return 'من فضلك ادخل النبذة التعريفية';
            } else {
              return null;
            }
          },
        ),
      ],
    );
  }
}

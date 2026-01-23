import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/pages/doctorDetails/widget/details_text_form_register.dart';

class TextFormRegistar extends StatelessWidget {
  const TextFormRegistar({super.key, required this.bloc});

  final PatientBloc bloc;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          ' ------ ادخل بيانات الحجز ----',
          style: TextStyles.headline.copyWith(
            color: AppColors.primaryBlueColor,
          ),
        ),
        Gap(30),
        detailsTextFormRegister(
          
          controller: bloc.nameController,
          text: 'اسم المريض',
          subText: 'الأسم',
        ),

        detailsTextFormRegister(
          controller: bloc.phoneController,
          text: 'رقم الهاتف',
          
          subText: 'الهاتف',
        ),

        detailsTextFormRegister(
          controller: bloc.bioController,
          text: 'وصف الحالة',
          subText: 'الوصف',
          maxLine: 4,
        ),
        Align(
          alignment: AlignmentGeometry.centerRight,

          child: Text(
            'تاريخ الحجز',
            style: TextStyles.body.copyWith(color: AppColors.blackColor),
          ),
        ),
        Gap(10),
      ],
    );
  }
}

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:se7ty/core/utils/assets.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/data/model/doctor_model.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/DoctorCard.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/no_doctor_found.dart';

// ignore: must_be_immutable
class Listviewdoctorcard extends StatelessWidget {
  Listviewdoctorcard({super.key, this.Speclization});
  String? Speclization;
  // bloc.add(PatientDetDoctorsRatingEvent());
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<PatientBloc>();
    return BlocBuilder<PatientBloc, PatientState>(
      builder: (context, state) {
        if (state is PatientLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is PatientSuccessState) {
          List<DoctorModel> doctors;
          if (Speclization == null) {
            doctors = bloc.doctorsRting;
          } else {
            doctors = bloc.doctorsSpeclization;
          }
          if (doctors.isEmpty) {
            return NoDoctorFound();
          }

          return ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              if (doctors[index].specialization != null &&
                  doctors[index].rating != null &&
                  doctors[index].image != null) {
                if (Speclization == null) {
                  //Rating Doctors
                  return DoctotCard.DoctorCard(doctor: doctors[index]);
                } else {
                  //Speclization Doctors
                  if (Speclization == doctors[index].specialization) {
                    return DoctotCard.DoctorCard(doctor: doctors[index]);
                  }
                }
              } else {
                return SizedBox();
              }
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 10);
            },
            itemCount: doctors.length,
          );
        } else {
          return const Center(child: Text('حدث خطأ أثناء تحميل البيانات'));
        }
      },
    );
  }
}

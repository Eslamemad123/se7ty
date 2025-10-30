import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:se7ty/features/Auth/data/model/doctor_model.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/DoctorCard.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/no_doctor_found.dart';

class ListDoctorSearch extends StatelessWidget {
  const ListDoctorSearch({super.key, required this.doctor});

  final List<DoctorModel> doctor;

  @override
  Widget build(BuildContext context) {
    if (doctor.isEmpty) {
      return NoDoctorFound();
    }
    return ListView.separated(
      itemBuilder: (context, index) {
        log('${doctor[index].name}    ${doctor.length}');
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
          child: DoctotCard.DoctorCard(doctor: doctor[index]),
        );
      },
      separatorBuilder: (context, index) {
        return Gap(10);
      },
      itemCount: doctor.length,
    );
  }
}

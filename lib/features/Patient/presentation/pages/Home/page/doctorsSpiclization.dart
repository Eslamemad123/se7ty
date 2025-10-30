import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/listViewDoctorCard.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';

class Doctorsspecialization extends StatelessWidget {
  Doctorsspecialization({super.key, required this.speclization});
  String speclization;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlueColor,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: Icon(Icons.arrow_back, color: AppColors.whiteColor),
        ),
        centerTitle: true,
        title: Text(speclization, style: TextStyles.headline),
      ),
      body: BlocProvider(
        create: (context) =>
            PatientBloc()..add(PatientDoctorSpeclizationEvent(speclization)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Listviewdoctorcard(Speclization: speclization),
        ),
      ),
    );
  }
}

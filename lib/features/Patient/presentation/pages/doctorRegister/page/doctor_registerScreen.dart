import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:intl/intl.dart';
import 'package:se7ty/components/buttons/main_button.dart';
import 'package:se7ty/core/extentions/dialog.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/data/model/doctor_model.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/DoctorCard.dart';
import 'package:se7ty/features/Patient/presentation/pages/doctorRegister/widget/get_available_appointments.dart';
import 'package:se7ty/features/Patient/presentation/pages/doctorRegister/widget/text_form_registar.dart';

class DoctorRegisterscreen extends StatefulWidget {
  DoctorRegisterscreen({super.key, required this.doctor});
  DoctorModel doctor;

  @override
  State<DoctorRegisterscreen> createState() => _DoctorRegisterscreenState();
}

class _DoctorRegisterscreenState extends State<DoctorRegisterscreen> {
  @override
  List<int> times = [];
  getAvailableTimes(selectedDate) async {
    times = getAvailableAppointments(
      selectedDate,
      widget.doctor.openHour ?? "0",
      widget.doctor.closeHour ?? "0",
    );
    setState(() {});
  }

  int selectedHour = -1;
  Widget build(BuildContext context) {
    var bloc = context.read<PatientBloc>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'احجز مع دكتورك',
          style: TextStyles.headline.copyWith(color: AppColors.whiteColor),
        ),
        backgroundColor: AppColors.primaryBlueColor,
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: Icon(Icons.arrow_back, color: AppColors.whiteColor),
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: bloc.formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: BlocListener<PatientBloc, PatientState>(
              listener: (context, state) {},
              child: Column(
                children: [
                  Gap(20),
                  DoctotCard.DoctorCard(
                    doctor: widget.doctor,
                    isClickable: false,
                  ),
                  Gap(15),
                  TextFormRegistar(bloc: bloc),
                  TextField(
                    readOnly: true,

                    controller: bloc.dateController,
                    onTap: () async {
                      var selectDate = await showDatePicker(
                        context: context,
                        firstDate: DateTime.now(),
                        initialDate: DateTime.now(),
                        lastDate: DateTime(2050),
                      );
                      if (selectDate != null) {
                        bloc.dateController.text = DateFormat(
                          "yyyy-MM-dd",
                        ).format(selectDate);
                      }
                      setState(() {
                        getAvailableTimes(selectDate);
                      });
                    },

                    decoration: InputDecoration(
                      hintText: 'DD/MM/YYYY',
                      hintStyle: TextStyles.body.copyWith(
                        color: AppColors.slateGrayColor,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: AppColors.light),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: AppColors.greenColor),
                      ),
                      filled: true,
                      fillColor: AppColors.greyTextForm,
                      prefixIconConstraints: BoxConstraints(
                        maxHeight: 35,
                        maxWidth: 35,
                      ),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: CircleAvatar(
                          radius: 10,
                          backgroundColor: AppColors.primaryBlueColor,

                          child: Icon(
                            Icons.calendar_month_rounded,
                            color: AppColors.whiteColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Gap(20),
                  Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: Text(
                      textAlign: TextAlign.start,
                      'وقت الحجز ',
                      style: TextStyles.body.copyWith(
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                  Gap(10),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (var i in times)
                        ChoiceChip(
                          label: Text(
                            (i > 9)
                                ? '${i.toString()}:00'
                                : '0${i.toString()}:00',
                            style: TextStyle(
                              color: i == selectedHour
                                  ? AppColors.whiteColor
                                  : AppColors.blackColor,
                            ),
                          ),
                          selected: i == selectedHour,
                          onSelected: (selected) {
                            setState(() {
                              selectedHour = i;
                              log('${selectedHour}      ${i}');
                            });
                          },
                          backgroundColor: AppColors.light,
                          selectedColor: AppColors.primaryBlueColor,
                          checkmarkColor: AppColors.whiteColor,
                          side: BorderSide(color: AppColors.light),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(30),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: MainButton(
          buttonText: 'تأكيد الحجز',
          onPressed: () {
            if (bloc.nameController.text.isNotEmpty &&
                bloc.nameController.text.isNotEmpty &&
                selectedHour != -1) {
              bloc.add(
                bookingEvent(
                  hour: selectedHour.toString(),
                  idDoctor: widget.doctor.uid ?? '',
                  locationDoctor: widget.doctor.address ?? '',
                  nameDoctor: widget.doctor.name ?? '',
                  context: context,
                ),
              );
            } else {
              showMyDialog(
                context,
                'الرجاء ادخال جميع البيانات',
                type: DialogType.error,
              );
            }
          },
        ),
      ),
    );
  }
}

import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:se7ty/components/buttons/main_button.dart';
import 'package:se7ty/components/inputs/main_text_form_field.dart';
import 'package:se7ty/core/extentions/dialog.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/services/firebase/firebaseProvider.dart';
import 'package:se7ty/core/utils/assets.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/data/model/patient_model.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';

class EditProfilePatient extends StatelessWidget {
  const EditProfilePatient({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false, // 👈 يخلي الصفحة تتحرك مع الكيبورد

      appBar: AppBar(
        title: Text('اعدادات لحساب'),
        backgroundColor: AppColors.primaryBlueColor,
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: AppColors.whiteColor),
        ),
      ),
      body: BlocBuilder<PatientBloc, PatientState>(
        builder: (context, state) {
          var bloc = context.read<PatientBloc>();
          if (state is PatientLoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is PatientSuccessgetPatientState) {
            PatientModel patient = state.patient;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              child: Column(
                children: [
                  CardSeeting(
                    subtext: patient.name ?? 'لم يضاف',
                    text: 'الاسم',
                  ),
                  CardSeeting(
                    subtext: patient.phone ?? 'لم يضاف',
                    text: 'رقم الهاتف',
                  ),
                  CardSeeting(
                    subtext: patient.city ?? 'لم يضاف',
                    text: 'المدينة',
                  ),
                  CardSeeting(
                    subtext: patient.bio ?? 'لم يضاف',
                    text: 'نبذة تعريفية',
                  ),
                  CardSeeting(subtext: patient.age ?? 'لم يضاف', text: 'العمر'),
                ],
              ),
            );
          } else {
            return Text('Error');
          }
        },
      ),
    );
  }
}

class CardSeeting extends StatelessWidget {
  CardSeeting({super.key, required this.text, required this.subtext});
  String text;
  String subtext;

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController(text: subtext);
    return BlocProvider(
      create: (context) => PatientBloc(),
      child: BlocBuilder<PatientBloc, PatientState>(
        builder: (context, state) {
          if (state is PatientSuccessUpdateProfileState) {
            showMyDialog(context, state.message, type: DialogType.success);
          } else if (state is PatientErroState) {
            showMyDialog(
              context,
              'حدث خطا اثناء تعديل البيانات',
              type: DialogType.error,
            );
          } else if (state is PatientLoadingState) {
            showLoadingDialog(context);
          }
          var bloc = context.read<PatientBloc>();
          return Column(
            children: [
              GestureDetector(
                onTap: () => showDialog(
                  context: context,
                  barrierDismissible: true, // تقدر تقفل الديالوج لما تدوس برا
                  barrierColor: Colors.black54,
                  builder: (BuildContext context) {
                    return Dialog(
                      
                      child: SizedBox(
                        width: 300,
                        height: 200,
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            children: [
                              MainTextFormField(
                                controller: controller,
                                label: '${text} ',
                                colorFill: AppColors.greyTextForm,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'من فضلك ادخل كلمة السر';
                                  }
                                  return null;
                                },
                                prefixIcon: AppAssets.profileSVG,
                              ),
                              Gap(30),
                              MainButton(
                                onPressed: () {
                                  bloc.add(
                                    PatientUpdateProfilePatientEvent(
                                      text,
                                      controller.text,
                                    ),
                                  );
                                  pop(context);
                                  pop(context);
                                },
                                buttonText: "تعديل ؟ ",
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.light,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(text, style: TextStyles.title),
                      ),
                      Spacer(),
                      Gap(10),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          subtext,
                          style: TextStyles.body.copyWith(
                            color: AppColors.darkGreyColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Gap(15),
            ],
          );
        },
      ),
    );
  }
}

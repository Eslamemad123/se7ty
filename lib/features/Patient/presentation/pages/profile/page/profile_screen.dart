import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/utils/assets.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Auth/data/model/patient_model.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';
import 'package:se7ty/features/Patient/presentation/pages/doctorDetails/widget/titlewidget.dart';

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    //  late var bloc;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlueColor,
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              pushTo(context: context, route: Routes.patientSetting,);
            },
            icon: SvgPicture.asset(
              AppAssets.settingSVG,
              colorFilter: ColorFilter.mode(
                AppColors.whiteColor,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
      body: BlocProvider(
        create: (context) => PatientBloc()..add(PatientGEtPatientEvent()),
        child: BlocBuilder<PatientBloc, PatientState>(
          builder: (context, state) {
            if (state is PatientLoadingState) {
              return Center(child: CircularProgressIndicator());
            } else if (state is PatientSuccessgetPatientState) {
              PatientModel patient = state.patient;
              return Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      // ------------ Header ---------------
                      Row(
                        children: [
                          Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                              CircleAvatar(
                                radius: 60,
                                backgroundColor: AppColors.whiteColor,
                                child: CircleAvatar(
                                  backgroundColor: AppColors.whiteColor,
                                  radius: 60,
                                  backgroundImage: (patient.image != null)
                                      ? NetworkImage(patient.image!)
                                      : const AssetImage(AppAssets.logo),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 30),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      "د. ${patient.name ?? ''}",
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyles.title,
                                    ),
                                    Gap(15),
                                    Text(
                                      "د. ${patient.city ?? 'لم تضاف'}",
                                      maxLines: 1,
                                      style: TextStyles.body,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),
                      Text(
                        "نبذه تعريفية",
                        style: TextStyles.body.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text(patient.bio ?? 'لم تضاف', style: TextStyles.small),
                      const SizedBox(height: 30),

                      const Divider(),
                      const SizedBox(height: 30),
                      Text(
                        "معلومات الاتصال",
                        style: TextStyles.body.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(15),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.light,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TitleWidget(
                              text: patient.email ?? '',
                              icon: Icons.email,
                            ),
                            const SizedBox(height: 15),
                            TitleWidget(
                              text: patient.phone ?? 'لم يضاف',
                              icon: Icons.call,
                            ),
                          ],
                        ),
                      ),
                      Gap(20),

                      const Divider(),

                      Gap(20),
                      Text(
                        "نبذه تعريفية",
                        style: TextStyles.body.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Center(
                        child: Text(
                          "لا يوجد حجوزات لديك",
                          style: TextStyles.small.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
            return Center(child: Text('errrrror'));
          },
        ),
      ),
    );
  }
}

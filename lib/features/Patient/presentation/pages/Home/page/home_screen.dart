import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/listViewDoctorCard.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/list_view_cart_doctor_home.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/search.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomePageState();
}

class _HomePageState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PatientBloc()..add(PatientDetDoctorsRatingEvent()),
      child: Home(),
    );
  }
}

class Home extends StatelessWidget {
   Home({super.key});
  User? user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: IconButton(
              splashRadius: 20,
              icon: const Icon(
                Icons.notifications_active,
                color: AppColors.darkGreyColor,
              ),
              onPressed: () {},
            ),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'صــــــحّـتــي',
          style: TextStyles.title.copyWith(color: AppColors.darkGreyColor),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'مرحبا، ',
                      style: TextStyles.body.copyWith(fontSize: 18),
                    ),
                    TextSpan(
                      text: user?.displayName,
                      style: TextStyles.title,
                    ),
                  ],
                ),
              ),
              const Gap(20),
              Text(
                "احجز الآن وكن جزءًا من رحلتك الصحية.",
                style: TextStyles.title.copyWith(
                  color: AppColors.darkGreyColor,
                  fontSize: 25,
                ),
              ),
              const SizedBox(height: 20),
              Search(), 
              const SizedBox(height: 20),
              //const SpecialistsBanner(),
              Text(
                "التخصصات",
                textAlign: TextAlign.center,
                style: TextStyles.title.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 20),
              listViewCartDoctorHome(),
              Gap(20),

              // ----------------  Top Rated --------------------,
              Text(
                "الأعلي تقييماً",
                textAlign: TextAlign.center,
                style: TextStyles.title.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 10),
              Listviewdoctorcard(),
            ],
          ),
        ),
      ),
    );
  }
}

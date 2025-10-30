// ignore_for_file: constant_identifier_names

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:se7ty/features/Auth/data/model/doctor_model.dart';
import 'package:se7ty/features/Auth/data/model/usertype.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:se7ty/features/Auth/presentation/pages/doctorDetails/page/doctorDetails.dart';
import 'package:se7ty/features/Auth/presentation/pages/login/page/loginScreen.dart';
import 'package:se7ty/features/Auth/presentation/pages/signUp/page/signUpScreen.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/page/doctorsSpiclization.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/page/home_screen.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_bloc.dart';
import 'package:se7ty/features/Patient/presentation/pages/Home/widget/doctorNameSearch.dart';
import 'package:se7ty/features/Patient/presentation/pages/doctorDetails/page/doctorProfileScreen.dart';
import 'package:se7ty/features/Patient/presentation/pages/doctorRegister/page/doctor_registerScreen.dart';
import 'package:se7ty/features/Patient/presentation/pages/main/page/nav_bar.dart';
import 'package:se7ty/features/Patient/presentation/pages/profile/page/changhPassword.dart';
import 'package:se7ty/features/Patient/presentation/pages/profile/page/editProfile.dart';

import 'package:se7ty/features/Patient/presentation/pages/profile/page/setting.dart';
import 'package:se7ty/features/doctor/presentation/pages/home/homeScreen.dart';
import 'package:se7ty/features/intro/onBoarding/page/onBoarding.dart';
import 'package:se7ty/features/intro/splash/splash.dart';
import 'package:se7ty/features/intro/welcom/welcomScreen.dart';

class Routes {
  static const String splash = '/';
  static const String onBoarding = '/OnBoarding';
  static const String welcom = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String DoctorEnterDeails = '/details';

  static const String Home_patient = '/home-p';
  static const String Main_patient = '/main-p';
  static const String chat = '/chat';
  static const String Search = '/Search';
  static const String HospitalDetails = '/hospital-details';
  static const String PatientDetails = '/patient-details';

  static const String EditProfile = '/EditProfile';
  static const String ChangePassword = '/ChangePassword';
  static const String Doctorsspec = '/Doctorsspec';
  static const String DoctorDetails = '/DoctorDetails';
  static const String HomeScreenDoctor = '/HomeScreenDoctor';
  static const String doctorRegister = '/doctorRegister';
  static const String patientSetting = '/patientSetting';
  static const String editProfile = '/editProfile';
  static const String changhpassword = '/Changhpassword';
  static const String doctorNameSearch = '/doctorNameSearch';

  static final routes = GoRouter(
    //hhgnfbvvb
    routes: [
      GoRoute(path: splash, builder: (context, state) => SplashScreen()),
      GoRoute(
        path: doctorNameSearch,
        builder: (context, state) => BlocProvider(
          create: (context) => PatientBloc(),
          child: DoctorNameSearch(doctorName: state.extra as String),
        ),
      ),
      GoRoute(
        path: changhpassword,
        builder: (context, state) => BlocProvider(
          create: (context) => PatientBloc(),
          child: Changhpassword(),
        ),
      ),
      GoRoute(
        path: editProfile,
        builder: (context, state) => BlocProvider(
          create: (context) => PatientBloc()..add(PatientGEtPatientEvent()),
          child: EditProfilePatient(),
        ),
      ),
      GoRoute(
        path: patientSetting,
        builder: (context, state) => SettingPatientScreen(),
      ),
      GoRoute(
        path: doctorRegister,
        builder: (context, state) => BlocProvider(
          create: (context) => PatientBloc(),
          child: DoctorRegisterscreen(doctor: state.extra as DoctorModel),
        ),
      ),
      GoRoute(
        path: onBoarding,
        builder: (context, state) => OnBoardingScreen(),
      ),
      GoRoute(path: welcom, builder: (context, state) => WelcomeScreen()),
      GoRoute(
        path: login,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthBloc(),
          child: Loginscreen(userType: state.extra as UserTypeEnum),
        ),
      ),
      GoRoute(
        //cghvjbknl;
        path: register,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthBloc(),
          child: SignUpscreen(userType: state.extra as UserTypeEnum),
        ),
      ),
      GoRoute(
        path: DoctorEnterDeails,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthBloc(),
          child: DoctorEnterDetails(),
        ),
      ),
      GoRoute(path: Home_patient, builder: (context, state) => HomeScreen()),
      GoRoute(
        path: Main_patient,
        builder: (context, state) => BlocProvider(
          create: (context) => PatientBloc(),
          child: PatientMainAppScreen(),
        ),
      ),
      GoRoute(
        path: Doctorsspec,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => PatientBloc(),
            child: Doctorsspecialization(speclization: state.extra as String),
          );
        },
      ),
      GoRoute(
        path: DoctorDetails,
        builder: (context, state) =>
            DoctorProfileScreen(doctorModel: state.extra as DoctorModel),
      ),
      GoRoute(
        path: HomeScreenDoctor,
        builder: (context, state) => HomeScrrenDoctor(),
      ),
    ],
  );
}

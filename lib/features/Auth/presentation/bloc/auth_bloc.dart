import 'dart:developer';
import 'dart:io' show File;
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:se7ty/core/services/local/local_helper.dart';
import 'package:se7ty/features/Auth/data/model/doctor_model.dart';
import 'package:se7ty/features/Auth/data/repo/auth_repo.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_events.dart';
import 'package:se7ty/features/Auth/presentation/bloc/auth_stat.dart';

class AuthBloc extends Bloc<AuthEvents, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on((event, emit) async {
      if (event is LoginEvent) {
        await login(emit, event);
      } else if (event is SignupEvent) {
        await signup(emit, event);
      } else if (event is DoctorUpdateEvent) {
        await updateDoctor(emit);
      } else if (event is SignInWithGoogleEvent) {
        await signInWithGoogle(emit);
      }
    });
  }

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final bioController = TextEditingController();
  final openHourController = TextEditingController();
  final closeHourController = TextEditingController();
  final addressController = TextEditingController();
  final phone1Controller = TextEditingController();
  final phone2Controller = TextEditingController();

  String? specialization;
  String? imagePath;
  File? file;

  login(Emitter<AuthState> emit, LoginEvent event) async {
    emit(AuthLoading());
    var result = await AuthRepo.loginRepo(
      emailController.text,
      passwordController.text,
    );
    result.fold(
      (error) {
        emit(AuthFailure(error));
      },
      (data) {
        emit(AuthSuccess(data));
      },
    );
  }

  signup(Emitter<AuthState> emit, SignupEvent event) async {
    emit(AuthLoading());

    var result = await AuthRepo.signupRepo(
      nameController.text,
      emailController.text,
      passwordController.text,
      event.userType,
    );

    result.fold(
      (error) {
        emit(AuthFailure(error));
      },
      (data) {
        emit(AuthSuccess(data));
      },
    );
  }

  updateDoctor(Emitter<AuthState> emit) async {
    emit(AuthLoading());
    log('>>>>>>>>>>> ${LocalHelper.getUserId()}');
    var doctor = DoctorModel(
      uid: LocalHelper.getUserId(),
      bio: bioController.text,
      openHour: openHourController.text,
      closeHour: closeHourController.text,
      address: addressController.text,
      phone1: phone1Controller.text,
      phone2: phone2Controller.text,
      specialization: specialization,
      image: imagePath,
      rating: 3,
    );

    var result = await AuthRepo.updateDoctorRepo(doctor);
    result.fold(
      (error) {
        emit(AuthFailure(error));
      },
      (data) {
        emit(ResisterSuccessState());
      },
    );
  }

  Future<UserCredential?> signInWithGoogle(Emitter<AuthState> emit) async {
    // Trigger the authentication flow
    emit(AuthLoading());

    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn.instance
          .authenticate();

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = googleUser!.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      emit(ResisterSuccessState());
      return await FirebaseAuth.instance.signInWithCredential(credential);
    } on Exception catch (e) {
      emit(AuthFailure('error'));
      log(e.toString());
    }
    return null;

    // Once signed in, return the UserCredential
  }
}

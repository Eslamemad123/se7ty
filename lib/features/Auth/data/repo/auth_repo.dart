import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:se7ty/core/services/firebase/firebaseProvider.dart';
import 'package:se7ty/core/services/local/local_helper.dart';
import 'package:se7ty/features/Auth/data/model/doctor_model.dart';
import 'package:se7ty/features/Auth/data/model/patient_model.dart';
import 'package:se7ty/features/Auth/data/model/usertype.dart';

class AuthRepo {
  static Future<Either<String, UserTypeEnum>> signupRepo(
    String name,
    String email,
    String password,
    UserTypeEnum userType,
  ) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      LocalHelper.setUserId(userCredential.user!.uid);

      if (userType == UserTypeEnum.doctor) {
        var doctor = DoctorModel(
          name: name,
          email: email,
          uid: userCredential.user!.uid,
        );
        await FireStoreProvider.createDoctor(doctor);
        log('>>>>>>D>>>>> ${LocalHelper.getUserId()}');

        userCredential.user!.updatePhotoURL('2');
        return Right(userType);
      } else {
        var patient = PatientModel(
          name: name,
          email: email,
          uid: userCredential.user!.uid,
        );
        await FireStoreProvider.createPatient(patient);
        log('>>>>>>P>>>>> ${LocalHelper.getUserId()}');

        userCredential.user!.updatePhotoURL('1');
        return Right(userType);
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return Left('كلمة السر ضعيفة للغاية');
      } else if (e.code == 'email-already-in-use') {
        return Left('هذا الايميل موجود بالفعل');
      }
    } catch (e) {
      return Left(e.toString());
    }
    return const Left('حدث خطأ غير متوقع');
  }

  static Future<Either<String, UserTypeEnum>> loginRepo(
    String email,
    String password,
  ) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      LocalHelper.setUserId(userCredential.user!.uid);
      if (userCredential.user!.photoURL == '2') {
        return Right(UserTypeEnum.doctor);
      } else {
        return Right(UserTypeEnum.patient);
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return Left('لا يوجد مستخدم بهذا الايميل.');
      } else if (e.code == 'wrong-password') {
        return Left('كلمة المرور غير صحيحة.');
      }
    }
    return const Left('حدث خطأ غير متوقع');
  }

  static Future<Either<String, bool>> updateDoctorRepo(
    DoctorModel doctor,
  ) async {
    try {
      FireStoreProvider.updateDoctor(doctor);
      return Right(true);
    } catch (e) {
      log(e.toString());
      return const Left('حدث خطأ غير متوقع');
    }

   // return const Left('حدث خطأ غير متوقع');
  }
}

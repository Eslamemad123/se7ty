import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:se7ty/core/extentions/dialog.dart';
import 'package:se7ty/core/routes/navigation.dart';
import 'package:se7ty/core/routes/routes.dart';
import 'package:se7ty/core/services/firebase/firebaseProvider.dart';
import 'package:se7ty/features/Auth/data/model/doctor_model.dart';
import 'package:se7ty/features/Auth/data/model/patient_model.dart';
import 'package:se7ty/features/Patient/data/model/bookingModel.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_events.dart';
import 'package:se7ty/features/Patient/presentation/bloc/patient_state.dart';

class PatientBloc extends Bloc<PatientEvents, PatientState> {
  PatientBloc() : super(PatientInatialState()) {
    on((event, emit) async {
      if (event is PatientDetDoctorsRatingEvent) {
        await getDoctorsRating(emit);
      } else if (event is PatientDoctorSpeclizationEvent) {
        await getDoctorsSpiclization(emit, event);
      } else if (event is PatientGEtPatientEvent) {
        await getPatientData(emit);
      } else if (event is PatientUpdatePasswordEvent) {
        await updatePassword(emit, event.context);
      } else if (event is PatientUpdateProfilePatientEvent) {
        await updateProfile(event.text, event.controller, emit);
      } else if (event is SearchForDoctorEvent) {
        await searchForDoctor(emit, event);
      } else if (event is bookingEvent) {
        await book(emit, event);
      } else if (event is GetBooksEvent) {
        await getBooks(emit);
      }
    });
  }
  List<DoctorModel> doctorsRting = [];
  List<BookingModel> books = [];
  List<DoctorModel> doctorsSearch = [];
  StreamSubscription? _booksSubscription;

  List<DoctorModel> doctorsSpeclization = [];
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final ageController = TextEditingController();
  final cityController = TextEditingController();
  final searchController = TextEditingController();

  final bioController = TextEditingController();
  final phoneController = TextEditingController();
  final dateController = TextEditingController();
  final newpasswordController = TextEditingController();
  final confirmNewpasswordController = TextEditingController();

  getDoctorsRating(Emitter<PatientState> emit) async {
    emit(PatientLoadingState());

    try {
      var doctor = await FireStoreProvider.getDoctorsRating();

      doctorsRting = doctor.docs
          .map(
            (doc) => DoctorModel.fromJson(doc.data() as Map<String, dynamic>),
          )
          .toList();
      emit(PatientSuccessState());
    } on Exception catch (e) {
      log(e.toString());
      emit(PatientErroState());
    }
  }

  getBooks(Emitter<PatientState> emit) async {
  emit(PatientLoadingState());

  await emit.forEach<QuerySnapshot>(
    FireStoreProvider.getBooks(), // لازم تكون Stream
    onData: (snapshot) {
      books = snapshot.docs
          .map(
            (doc) =>
                BookingModel.fromJson(doc.data() as Map<String, dynamic>),
          )
          .toList();

      return PatientSuccessState();
    },
    onError: (error, stackTrace) {
      log(error.toString());
      return PatientErroState();
    },
  );
}


  getDoctorsSpiclization(
    Emitter<PatientState> emit,
    PatientDoctorSpeclizationEvent event,
  ) async {
    emit(PatientLoadingState());

    try {
      var doctor = await FireStoreProvider.getDoctorsSpeclization(
        event.Speclization,
      );

      doctorsSpeclization = doctor.docs
          .map(
            (doc) => DoctorModel.fromJson(doc.data() as Map<String, dynamic>),
          )
          .toList();

      emit(PatientSuccessState());
    } on Exception catch (e) {
      log(e.toString());
      emit(PatientErroState());
    }
  }

  getPatientData(Emitter<PatientState> emit) async {
    emit(PatientLoadingState());
    try {
      String idUser = FirebaseAuth.instance.currentUser!.uid;
      PatientModel patient = await FireStoreProvider.getPatient(idUser);
      emit(PatientSuccessgetPatientState(patient));
    } on Exception catch (e) {
      emit(PatientErroState());
      log(e.toString());
    }
  }

  Future<void> updatePassword(
    Emitter<PatientState> emit,
    BuildContext context,
  ) async {
    emit(PatientLoadingState());
    try {
      await FireStoreProvider.updatePassword(
        confirmNewpasswordController.text,
      ).whenComplete(() {
        if (!emit.isDone) {
          emit(PatientSuccessState());
        }
      });
      emit(PatientSuccessState());
      showMyDialog(
        context,
        'تم تغيير الباسورد بنجاح',
        type: DialogType.success,
      );
      pop(context);
    } on Exception catch (e) {
      log(e.toString());
      emit(PatientErroState());
      showMyDialog(
        context,
        'حصل خطا اثناء تغيير كلمة السر',
        type: DialogType.error,
      );
    }
  }

  updateProfile(String text, String controller, Emitter<PatientState> emit) {
    emit(PatientLoadingState());
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;
      if (text == 'الاسم') {
        FireStoreProvider.updatePatient(
          PatientModel(name: controller, uid: uid),
        );
      } else if (text == 'رقم الهاتف') {
        FireStoreProvider.updatePatient(
          PatientModel(phone: controller, uid: uid),
        );
      } else if (text == 'المدينة') {
        FireStoreProvider.updatePatient(
          PatientModel(city: controller, uid: uid),
        );
      } else if (text == 'العمر') {
        FireStoreProvider.updatePatient(
          PatientModel(age: controller, uid: uid),
        );
      } else if (text == 'نبذة تعريفية') {
        FireStoreProvider.updatePatient(
          PatientModel(bio: controller, uid: uid),
        );
      }
      emit(PatientSuccessUpdateProfileState('تم التعديل بنجاح'));
    } on Exception catch (e) {
      emit(PatientErroState());

      log(e.toString());
    }
  }

  searchForDoctor(
    Emitter<PatientState> emit,
    SearchForDoctorEvent event,
  ) async {
    try {
      emit(PatientLoadingState());
      var doctor = await FireStoreProvider.searchForDoctor(event.nameDoctor);
      doctorsSearch = doctor.docs
          .map(
            (doc) => DoctorModel.fromJson(doc.data() as Map<String, dynamic>),
          )
          .toList();

      emit(SearchForDoctorState(doctorsSearch));
    } on Exception catch (e) {
      log(e.toString());
      emit(PatientErroState());
    }
  }

  book(Emitter<PatientState> emit, bookingEvent event) {
    final docRef = FirebaseFirestore.instance.collection('bookings').doc();
    var book = BookingModel(
      idBooking: docRef.id,
      idPatient: FirebaseAuth.instance.currentUser!.uid,
      idDoctor: event.idDoctor,
      name: nameController.text,
      phone: phoneController.text,
      description: bioController.text,
      date: dateController.text,
      hour: event.hour,
      nameDoctor: event.nameDoctor,
      locationDoctor: event.locationDoctor,
    );
    try {
      FireStoreProvider.createBook(book);
      pushAndRemoveUntil(context: event.context, route: Routes.Main_patient);
      showMyDialog(
        event.context,
        'تم حجز المعاد بنجاح ',
        type: DialogType.success,
      );
    } on Exception catch (e) {
      log('error booking${e.toString()}');
    }
  }
}

import 'package:se7ty/features/Auth/data/model/doctor_model.dart';
import 'package:se7ty/features/Auth/data/model/patient_model.dart';

class PatientState {}

class PatientInatialState extends PatientState {}

class PatientLoadingState extends PatientState {}

class SearchForDoctorState extends PatientState {
  SearchForDoctorState(this.doctors);
  List<DoctorModel> doctors;
}

class PatientSuccessState extends PatientState {}

class PatientSuccessUpdateProfileState extends PatientState {
  String message;
  PatientSuccessUpdateProfileState(this.message);
}

class PatientSuccessgetPatientState extends PatientState {
  PatientModel patient;
  PatientSuccessgetPatientState(this.patient);
}

class PatientErroState extends PatientState {}

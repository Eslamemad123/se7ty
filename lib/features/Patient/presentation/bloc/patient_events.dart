import 'package:flutter/material.dart';

class PatientEvents {}

class PatientDetDoctorsRatingEvent extends PatientEvents {}

class PatientDoctorSpeclizationEvent extends PatientEvents {
  PatientDoctorSpeclizationEvent(this.Speclization);
  String Speclization;
}

class PatientUpdateProfilePatientEvent extends PatientEvents {
  PatientUpdateProfilePatientEvent(this.text, this.controller);
  String text;
  String controller;
}
class SearchForDoctorEvent extends PatientEvents {
  SearchForDoctorEvent(this.nameDoctor);
  String nameDoctor;
}
class PatientGEtPatientEvent extends PatientEvents {}

class PatientUpdatePasswordEvent extends PatientEvents {
  BuildContext context;
  PatientUpdatePasswordEvent(this.context);
}

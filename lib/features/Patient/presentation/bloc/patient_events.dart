import 'package:flutter/material.dart';

class PatientEvents {}

class PatientDetDoctorsRatingEvent extends PatientEvents {}
class GetBooksEvent extends PatientEvents {}

class bookingEvent extends PatientEvents {
  String nameDoctor;
  String locationDoctor;
  String hour;
  String idDoctor;
  BuildContext context;
  bookingEvent({
    required this.hour,
    required this.idDoctor,
    required this.locationDoctor,
    required this.nameDoctor,
    required this.context
  });
}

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

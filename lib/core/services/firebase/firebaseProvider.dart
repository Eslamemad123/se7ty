import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:se7ty/features/Auth/data/model/doctor_model.dart';
import 'package:se7ty/features/Auth/data/model/patient_model.dart';
import 'package:se7ty/features/Patient/data/model/bookingModel.dart';

class FireStoreProvider {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static final CollectionReference _patientCollection = _firestore.collection(
    'Patients',
  );
  static final CollectionReference _doctorCollection = _firestore.collection(
    'Doctors',
  );
  static final CollectionReference _booksCollection = _firestore.collection(
    'Books',
  );

  static createDoctor(DoctorModel doctor) {
    _doctorCollection.doc(doctor.uid).set(doctor.toJson());
  }

  static createBook(BookingModel book) {
    _booksCollection.doc(book.idBooking).set(book.toJson());
  }

  static Future<PatientModel> getPatient(String id) async {
    final docSnapshot = await _patientCollection.doc(id).get();

    return PatientModel.fromJson(docSnapshot.data()! as Map<String, dynamic>);
  }

  static createPatient(PatientModel patient) {
    _patientCollection.doc(patient.uid).set(patient.toJson());
  }

  static updateDoctor(DoctorModel doctor) {
    _doctorCollection.doc(doctor.uid).update(doctor.toUpdateData());
  }

  static updatePatient(PatientModel patient) {
    _patientCollection.doc(patient.uid).update(patient.toUpdateData());
  }

  static getDoctorById(String id) {
    return _doctorCollection.doc(id).get();
  }

  static Future<QuerySnapshot> getDoctorsRating() {
    return _doctorCollection
        .orderBy('rating', descending: true)
        .limit(10)
        .get();
  }

  static Stream<QuerySnapshot> getBooks() {
    return FirebaseFirestore.instance
        .collection('Books')
        .orderBy('date')
        .snapshots();
  }

  static Future<QuerySnapshot> getDoctorsSpeclization(String Speclization) {
    return _doctorCollection
        .where('specialization', isEqualTo: Speclization)
        .get();
  }

  static updatePassword(String newPassword) async {
    final user = await FirebaseAuth.instance.currentUser;
    if (user != null) {
      await user.updatePassword(newPassword);
    }
  }

  static Future<QuerySnapshot> searchForDoctor(String doctorName) {
    return _doctorCollection.orderBy('name').startAt([doctorName]).endAt([
      '$doctorName\uf8ff',
    ]).get();
  }

  static deleteBook(String id) {
    _booksCollection.doc(id).delete();
  }
}

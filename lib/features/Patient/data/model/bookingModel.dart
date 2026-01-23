class BookingModel {
  final String idBooking;
  final String idPatient;
  final String idDoctor;

  final String name;
  final String phone;
  final String description;

  final String date; // مثال: 2026-01-23
  final String hour; // مثال: 4:00 PM

  final String nameDoctor;
  final String locationDoctor;

  BookingModel({
    required this.idBooking,
    required this.idPatient,
    required this.idDoctor,
    required this.name,
    required this.phone,
    required this.description,
    required this.date,
    required this.hour,
    required this.nameDoctor,
    required this.locationDoctor,
  });

  /// ===== From JSON =====
  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      idBooking: json['idBooking'],
      idPatient: json['idPatient'],
      idDoctor: json['idDoctor'],
      name: json['name'],
      phone: json['phone'],
      description: json['description'],
      date: json['date'],
      hour: json['hour'],
      nameDoctor: json['nameDoctor'],
      locationDoctor: json['locationDoctor'],
    );
  }

  /// ===== To JSON =====
  Map<String, dynamic> toJson() {
    return {
      'idBooking': idBooking,
      'idPatient': idPatient,
      'idDoctor': idDoctor,
      'name': name,
      'phone': phone,
      'description': description,
      'date': date,
      'hour': hour,
      'nameDoctor': nameDoctor,
      'locationDoctor': locationDoctor,
    };
  }
}

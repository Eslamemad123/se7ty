List<int> getAvailableAppointments(
  DateTime date,
  String startTime,
  String endTime,
) {
  int startHour = int.parse(startTime);
  int endHour = int.parse(endTime);
  List<int> time = [];
  for (int i = startHour; i <= endHour; i++) {
    DateTime DateNow = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    int diffrentDays = date.difference(DateNow).inDays;
    if (diffrentDays != 0) {
      time.add(i);
    } else {
      if (i > DateTime.now().hour) {
        time.add(i);
      }
    }
  }
  return time;
}

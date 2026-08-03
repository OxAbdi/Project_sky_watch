class DailyForecastModel {
  final String dayName;
  final String dateLabel;
  final double temperature;
  final String condition;

  DailyForecastModel({
    required this.dayName,
    required this.dateLabel,
    required this.temperature,
    required this.condition,
  });

  factory DailyForecastModel.fromJson(Map<String, dynamic> json) {
    String fullDateTime = json['dt_txt'];
    String datePart = fullDateTime.split(' ')[0];
    DateTime date = DateTime.parse(datePart);

    List<String> dayNames = [
      'MONDAY',
      'TUESDAY',
      'WEDNESDAY',
      'THURSDAY',
      'FRIDAY',
      'SATURDAY',
      'SUNDAY',
    ];
    List<String> monthNames = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    String dayName = dayNames[date.weekday - 1];
    String monthName = monthNames[date.month - 1];
    String dateLabel = '$monthName ${date.day}';

    return DailyForecastModel(
      dayName: dayName,
      dateLabel: dateLabel,
      temperature: json['main']['temp'].toDouble(),
      condition: json['weather'][0]['main'],
    );
  }
}

class ForecastModel {
  final String time;
  final double temperature;
  final String condition;

  ForecastModel({
    required this.time,
    required this.temperature,
    required this.condition,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    String dateTimeText = json['dt_txt'];
    String time = dateTimeText.split(' ')[1].substring(0, 5);

    return ForecastModel(
      time: time,
      temperature: json['main']['temp'].toDouble(),
      condition: json['weather'][0]['main'],
    );
  }
}

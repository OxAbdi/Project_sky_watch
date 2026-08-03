String getWeatherImage(String condition) {
  if (condition == 'Clear') {
    return 'assets/images/sunny.png';
  } else if (condition == 'Clouds') {
    return 'assets/images/clouds.png';
  } else if (condition == 'Rain' || condition == 'Drizzle') {
    return 'assets/images/cloudwithsunrain.png';
  } else if (condition == 'Thunderstorm') {
    return 'assets/images/storm.png';
  } else if (condition == 'Snow') {
    return 'assets/images/storm.png';
  } else if (condition == 'Mist' || condition == 'Fog' || condition == 'Haze') {
    return 'assets/images/cloudwithsunrain.png';
  } else {
    return 'assets/images/sunny.png';
  }
}

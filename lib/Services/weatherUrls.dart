class WeatherUrls {

  static const String apiKey = "495bc1d3ffb74a95aa250856250707";
  static const String baseUrl = "http://api.weatherapi.com/v1/forecast.json";

  static String forecastApi(String cityName) {
    return "$baseUrl?key=$apiKey&q=$cityName&days=7";
  }

}
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class WeatherController extends GetxController {
  double? temperature;
  double? windSpeed;
  bool isLoading = true;

  Future<void> fetchWeather() async {
    var url = Uri.parse(
      "https://api.open-meteo.com/v1/forecast?latitude=33.688&longitude=71.481&current=temperature_2m,wind_speed_10m",
    );

    var response = await http.get(url);

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      temperature = data["current"]["temperature_2m"];
      windSpeed = data["current"]["wind_speed_10m"];

      isLoading = false;

      update();
    }
  }

  @override
  void onInit() {
    fetchWeather();
    super.onInit();
  }
}

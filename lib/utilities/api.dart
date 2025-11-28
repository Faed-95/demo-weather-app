import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app1/utilities/current_location.dart';

class Location {
  static const initialUrl = 'http://api.weatherapi.com/v1';
  static final apiKey = "9aecc19cc6584f8d8a461742251011";

  static String? city;
  static bool isCity = true;

  static getWeather() async {
    Uri url;

    if (city != null) {
      url = Uri.parse("$initialUrl/current.json?key=$apiKey&q=$city&aqi=no");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else if (response.statusCode == 400) {
        return {"error": true};
      } else {
        throw Exception("Failed to fetch weather");
      }
    } else {
      Position currentPosition = await getPosition();
      var lat = currentPosition.latitude;
      var log = currentPosition.longitude;

      var uri = "$initialUrl/current.json?key=$apiKey&q=$lat,$log&aqi=no";
      var url = Uri.parse(uri);
      var response = await http.get(url);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to fetch weather');
      }
    }
  }
}

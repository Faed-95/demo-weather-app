import 'package:geolocator/geolocator.dart';

getPosition() async {
  bool isEnabled;
  LocationPermission permission;

  isEnabled = await Geolocator.isLocationServiceEnabled();
  if (!isEnabled) {
    return Future.error('Location services is not enabled');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    await Geolocator.requestPermission();

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Turn on location to continue forward');
    }
  }

  return await Geolocator.getCurrentPosition();
}

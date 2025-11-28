import 'package:flutter/material.dart';

background(weather) {
  final condition = weather!['current']['condition']['code'];

  if (condition == null) {
    return BoxDecoration(
      gradient: RadialGradient(
        center: Alignment.bottomLeft,
        radius: 2,
        colors: [Colors.red, Colors.blue],
      ),
    );
  }

  dynamic colour = {
    1000: [
      const Color.fromARGB(255, 240, 217, 9),
      const Color.fromARGB(255, 206, 195, 202),
    ],
    1003: [Colors.red, Colors.blue],
    1006: [
      const Color.fromARGB(255, 203, 213, 214),
      const Color.fromARGB(255, 73, 145, 212),
    ],
    1030: [
      Color.fromARGB(255, 27, 105, 215),
      Color.fromARGB(255, 156, 178, 201),
    ],
  };

  final color = colour[condition] ?? [Colors.white, Colors.black];

  return BoxDecoration(gradient: RadialGradient(
    colors: color,
    radius: 2,
    center: Alignment.bottomRight
    ));
}

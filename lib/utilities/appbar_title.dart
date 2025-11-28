
import 'package:flutter/material.dart';

title(weather) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('${weather!['location']['name']}', style: TextStyle(fontSize: 16)),

      Text('${weather!['location']['country']}', style: TextStyle(fontSize: 16)),

      Text(
        '${weather!['location']['localtime']}',
        style: TextStyle(fontSize: 16),
      ),
    ],
  );
}

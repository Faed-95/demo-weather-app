import 'package:flutter/material.dart';
import 'package:glass/glass.dart';
import 'package:google_fonts/google_fonts.dart';

weatherBody(weather) {
  return SingleChildScrollView(
    child: Center(
      child: Column(
        children: [
          SizedBox(height: 80),
          Container(
            height: 340,
            width: 260,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                SizedBox(height: 60),
                SizedBox(
                  height: 50,
                  width: 220,
                  child: Card(
                    color: Colors.white.withValues(alpha: 0.5),
                    child: Center(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.location_pin, color: Colors.white),
                            SizedBox(width: 5),
                            Text(
                              '${weather!['location']['name']}',
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Image.network(
                  'https:${weather!['current']['condition']['icon']}',

                  height: 80,
                ),

                Text(
                  '  ${weather!['current']['temp_c']}\u00B0C',
                  style: GoogleFonts.charm(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Center(
                  child: Text(
                    ' ${weather!['current']['condition']['text']}',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ).asGlass(clipBorderRadius: BorderRadius.circular(20)),
          SizedBox(height: 50),

          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    height: 100,
                    width: 100,
                    child: Center(
                      child: Text(
                        "   Wind\n${weather['current']['wind_kph']} km/h",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 100,
                    width: 100,
                    child: Center(
                      child: Text(
                        "   Humidity\n        ${weather['current']['humidity']}% ",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 50),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    height: 100,
                    width: 100,
                    child: Center(
                      child: Text(
                        " Feels like\n   ${weather['current']['feelslike_c']}\u00B0C",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 100,
                    width: 100,
                    child: Center(
                      child: Text(
                        "   UV index\n       ${weather['current']['uv']}",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

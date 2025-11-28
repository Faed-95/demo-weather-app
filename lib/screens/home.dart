import 'package:flutter/material.dart';
import 'package:weather_app1/utilities/api.dart';
import 'package:weather_app1/utilities/appbar_title.dart';
import 'package:weather_app1/utilities/background.dart';
import 'package:weather_app1/utilities/weather_body.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Map<String, dynamic>? weather;

  final searchController = TextEditingController();
  bool isSearching = false;

  fetchWeather() async {
    final data = await Location.getWeather();
    setState(() {
      weather = data;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  showSnack(message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = weather == null;

    return AnimatedContainer(
      height: MediaQuery.of(context).size.height * 6,
      duration: Duration(seconds: 2),
      curve: Curves.easeIn,
      decoration: isLoading ? null : background(weather),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            Location.city = null;
            fetchWeather();
          },
          child: Icon(Icons.refresh),
        ),
        appBar: AppBar(
          toolbarHeight: 80,
          backgroundColor: Colors.black,
          foregroundColor: Colors.amberAccent,
          title: isLoading ? Text('Loading....') : title(weather),
          actions: [
            isSearching
                ? Row(
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width *.4,
                        child: TextField(
                          style: TextStyle(color: Colors.white),
                          cursorColor: Colors.white,
                          controller: searchController,
                          onSubmitted: (value) async {
                            Location.city = searchController.text;
                            final result = await Location.getWeather();

                            if (result != null && result["error"] == true) {
                              showSnack('Location not found');
                              return;
                            }

                            setState(() {
                              weather = result;
                              isSearching = false;
                              searchController.clear();
                            });
                          },
                          decoration: InputDecoration(
                            hintText: 'Enter Location',
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.red),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            isSearching = false;
                          });
                        },
                        icon: Icon(Icons.cancel),
                      ),
                    ],
                  )
                : IconButton(
                    onPressed: () {
                      setState(() {
                        isSearching = true;
                      });
                    },
                    icon: Icon(Icons.search),
                  ),
          ],
        ),
        body: isLoading
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: CircularProgressIndicator(color: Colors.blue),
                    ),
                  ],
                ),
              )
            : weatherBody(weather),
      ),
    );
  }
}

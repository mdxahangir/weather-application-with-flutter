import 'package:flutter/material.dart';
import 'package:novren_ecom/model/weather_model.dart';
import 'package:novren_ecom/service/api_service.dart';
import 'package:novren_ecom/ui/components/HourlyWeatherListItem.dart';
import 'package:novren_ecom/ui/components/future_forcast_list_item.dart';
import 'package:novren_ecom/ui/components/todays_weather.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<HomePage> {
  ApiService apiService = ApiService();
  final _textFieldController = TextEditingController();
  String searchText =" ";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Flutter Weather App"),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search)),
          IconButton(onPressed: (){}, icon: Icon(Icons.my_location)),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder(
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              WeatherModel? weatherModel = snapshot.data;

              return SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    TodaysWeather(weatherModel: weatherModel),

                    const SizedBox(height: 10),
                    const Text(
                      "Weather by Hours",
                      style: TextStyle(color: Colors.white, fontSize: 22),
                    ),
                    const SizedBox(height: 10),

                    SizedBox(
                      height: 150,
                      child: ListView.builder(
                        itemBuilder: (context, index) {
                          Hour? hour = weatherModel
                              ?.forecast
                              ?.forecastday?[0]
                              .hour?[index];

                          return Hourlyweatherlistitem(hour: hour);
                        },
                        itemCount: weatherModel
                            ?.forecast
                            ?.forecastday?[0]
                            .hour
                            ?.length,
                        scrollDirection: Axis.horizontal,
                      ),
                    ),

                    const SizedBox(height: 10),
                    const Text(
                      "Next 7 days weather ",
                      style: TextStyle(color: Colors.white, fontSize: 22),
                    ),
                    const SizedBox(height: 10),

                    Expanded(
                      child: ListView.builder(
                        itemBuilder: (context, index) {
                          Forecastday? forecastday =
                              weatherModel?.forecast?.forecastday?[index];
                          return FutureForecastListItem(
                            forecastday: forecastday,
                          );
                        },
                        itemCount: weatherModel?.forecast?.forecastday?.length,
                      ),
                    ),
                  ],
                ),
              );
            }

            if (snapshot.hasError) {
              return Center(child: Text("Error has occured"));
            }
            return Center(child: CircularProgressIndicator());
          },
          future: apiService.getWeatherData(searchText),
        ),
      ),
    );
  }
}

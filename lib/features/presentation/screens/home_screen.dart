import 'package:flutter/material.dart';
import 'package:weather/features/presentation/widgets/empty_view.dart';
import 'package:weather/features/presentation/widgets/error_view.dart';
import 'package:weather/features/presentation/widgets/loading_view.dart';
import 'package:weather/features/presentation/widgets/search_section.dart';
import 'package:weather/features/presentation/widgets/weather_container.dart';
import 'package:weather/features/presentation/widgets/weather_header.dart';

import '../../data/models/weather.dart';
import '../../data/services/weather_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController controller = TextEditingController();
  final WeatherService weatherService = WeatherService();

  Weather? weather;
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchWeather() async {
    final city = controller.text.trim();

    if (city.isEmpty) return;

    FocusScope.of(context).unfocus(); // يقفل الكيبورد

    setState(() {
      isLoading = true;
      errorMessage = null;
      weather = null;
    });

    final result = await weatherService.getWeather(city);

    setState(() {
      isLoading = false;

      if (result == null) {
        errorMessage = "City not found or something went wrong";
      } else {
        weather = result;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF4A90E2),
              Color(0xFF6FB1FC),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
              const WeatherHeader(),

              SearchSection(
               controller: controller,
               onSearch: fetchWeather,
              ),

              Expanded(
               child: Builder(
               builder: (_) {
                if (isLoading) {
                 return const LoadingView();
                }

                if (errorMessage != null) {
                 return ErrorView(message: errorMessage!);
                }

                if (weather != null) {
                 return Center(
                  child: WeatherContainer(
                   weather: weather!,
                  ),
                 );
                }

                return const EmptyView();
                },
               ),
              ),
             ],
            )
          ),
        ),
      ),
    );
  }
}
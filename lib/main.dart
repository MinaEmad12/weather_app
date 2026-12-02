import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:weather_app/cubit/state_weather_cubit.dart';
import 'package:weather_app/cubit/weather_cubit.dart';

import 'package:weather_app/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  runApp(
    BlocProvider(
      create: (context) => WeatherCubit(),
      child: const WeatherApp(),
    ),
  );
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherCubit, StateWeatherCubit>(
        builder: (context, state) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          appBarTheme:
              BlocProvider.of<WeatherCubit>(context).weatherModel != null
                  ? AppBarTheme(
                      backgroundColor: BlocProvider.of<WeatherCubit>(context)
                          .weatherModel!
                          .getThemeColor())
                  : null,
        ),
        home: HomePage(),
      );
    });
  }
}

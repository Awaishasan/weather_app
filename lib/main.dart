import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/res/bottom_bar/bottom_nav_bar.dart';
import 'package:weather_app/res/routes/app_router.dart';
import 'package:weather_app/view/weather_screen.dart';
import 'package:weather_app/view_models/location_view_model.dart';
import 'package:weather_app/view_models/weather_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [

       ChangeNotifierProvider(create: (context) => WeatherViewModel(),),
       ChangeNotifierProvider(create: (context) => LocationViewModel(),),

    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRouter.bottomNavigationbar,
      onGenerateRoute: AppRouter.onGenerateRoute,
      navigatorKey: AppRouter.key,
    ),
    );
  }
}





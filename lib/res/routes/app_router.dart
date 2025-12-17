import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import '../../view/weather_screen.dart';
import '../bottom_bar/bottom_nav_bar.dart';


class AppRouter {

  static const String weatherScreen = "/weatherScreen";
  static const String bottomNavigationbar = "/bottomNavigationbar";


  static final key = GlobalKey<NavigatorState>();



  static Route onGenerateRoute(RouteSettings settings) {
    debugPrint('Current Route: ${settings.name}');
    switch (settings.name) {
      case '/':
      case weatherScreen:
        return _navigate(WeatherScreen());

        case bottomNavigationbar:
        return _navigate(BottomNavigationbar());




      default:
        return _onRouteError();
    }



  }


  static Route _onRouteError(){

    return MaterialPageRoute(builder: (context) {
      return Scaffold(
        appBar: AppBar(title: Text("Screen is under development"),),
        body: Center(child: Text("The screen is under development",style: TextStyle(fontSize: 20),)),
      );
    },);
  }




  static Route _navigate(Widget widget) {
    return MaterialPageRoute(builder: (_) => widget);
  }

  static push(String route, {Object? arguments}) {

    key.currentState!.pushNamed(route, arguments: arguments);
  }

}


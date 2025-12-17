import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../view/geo_location.dart';


import '../../view/weather_detail_screen.dart';
import '../../view/weather_screen.dart';




class BottomNavigationbar extends StatefulWidget {
  const BottomNavigationbar({super.key});

  @override
  State<BottomNavigationbar> createState() => _BottomNavigationbarState();
}

class _BottomNavigationbarState extends State<BottomNavigationbar> {
  PersistentTabController _controller = PersistentTabController(initialIndex: 0);

  List<Widget> _buildScreens() {
    return [
      GeolocationScreen(),
      WeatherScreen(),
     //WeatherDeatilView()
      WeatherDetailScreen()


    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: Icon(Icons.location_on_outlined),
        title: ("Weather"),
        activeColorPrimary: Color(0xff9C76CCFF),
        inactiveColorPrimary: Colors.white,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(Icons.add_circle_outline),
        title: ("Search"),
        activeColorPrimary: Color(0xff9C76CCFF),
        inactiveColorPrimary: Colors.white,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(Icons.drag_handle_rounded),
        title: ("Settings"),
        activeColorPrimary: Color(0xff9C76CCFF),
        inactiveColorPrimary: Colors.white,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: _controller,
      screens: _buildScreens(),
      items: _navBarsItems(),
      confineToSafeArea: true,

      backgroundColor: Color(0xff573e94),
      handleAndroidBackButtonPress: true,
      resizeToAvoidBottomInset: true,
      stateManagement: true,

      decoration: NavBarDecoration(
       // borderRadius: BorderRadius.circular(10.0),
        colorBehindNavBar: Color(0xff3E2D8F),
      ),
     // popAllScreensOnTapOfSelectedTab: true,
      navBarStyle: NavBarStyle.style9,
    );
  }
}

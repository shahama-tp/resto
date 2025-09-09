import 'package:flutter/material.dart';
import 'package:resto_home_page/home.dart';


void main() {
  runApp(const RestaurantApp());
}

class RestaurantApp extends StatelessWidget {
  const RestaurantApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant Dashboard',
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

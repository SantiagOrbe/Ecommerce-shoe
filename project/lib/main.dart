import 'package:flutter/material.dart';
import 'package:project/models/cart.dart';
import 'package:project/pages/about_page.dart';
import 'package:project/pages/home_page.dart';
import 'package:project/pages/intro_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:(context) => Cart(),
      builder: (context,child)=> MaterialApp(
        title: 'Shoe Shop',
        debugShowCheckedModeBanner: false,
        routes: {
          '/intro': (context) => IntroPage(),
          '/about_page': (context) => AboutPage(),
        },
        home: IntroPage(),
      )
    );
  }
}


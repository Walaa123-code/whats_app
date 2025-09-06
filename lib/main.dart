import 'package:flutter/material.dart';
import 'package:whats_app/splash_scree.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      // initialRoute: HomeScreen.routeName,
      // routes: {
      //   HomeScreen.routeName: (context) => HomeScreen(),
      //   CallScreen.routeName: (context) => CallScreen(),
      //   UpdateScreen.routeName: (context) => UpdateScreen(),
      // },
    );
  }

  }

import 'package:flutter/material.dart';
import 'package:x_o_game/pages/first_screen.dart';
import 'package:x_o_game/pages/play_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: FirstScreen.routeName,
      routes: {
        FirstScreen.routeName: (context) => FirstScreen(),
        PlayScreen.routeName: (context) => PlayScreen(),
      },
    );
  }
}

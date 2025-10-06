import 'package:flutter/material.dart';
import 'package:hashnex/Screen/login_screen.dart';
import 'constant.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Rubik',
      ),
      title: APP_NAME,
      home: LoginScreen(),
    );
  }
}

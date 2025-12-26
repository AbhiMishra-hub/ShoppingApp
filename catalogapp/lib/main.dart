import 'package:catalogapp/homepage.dart';
import 'package:flutter/material.dart';
import 'package:catalogapp/loginpage.dart';
void main(){
  runApp(MyApp());  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home:Homepage(),   if default route set to homepage
      themeMode:ThemeMode.light,
      darkTheme: ThemeData(
        brightness: Brightness.dark
      ),
      initialRoute: "/",
      routes: {
        "/":(context)=>Homepage(),
        "/home":(context)=>Loginpage()
      },
    );
  }
}
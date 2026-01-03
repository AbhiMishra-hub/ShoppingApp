import 'package:catalogapp/homeWidgets/catalog_items.dart';
import 'package:catalogapp/homedetail.dart';
import 'package:catalogapp/homepage.dart';
import 'package:catalogapp/models/catalog.dart';
import 'package:flutter/material.dart';
import 'package:catalogapp/loginpage.dart';
import 'package:catalogapp/cart.dart';
void main(){

  runApp(MyApp());  
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     
      themeMode:ThemeMode.light,
      theme:ThemeData(
        appBarTheme: AppBarTheme(
          color:Colors.deepPurpleAccent,
          elevation: 25,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
        ), 
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark
      ),
      initialRoute: "/",
      routes: {
        "/":(context)=>Homepage(),
        "/home":(context)=>Loginpage(),
        "/cart":(context)=>Cart(),
        // "/detail":(context)=>homedetail()
      },
    );
  }
}
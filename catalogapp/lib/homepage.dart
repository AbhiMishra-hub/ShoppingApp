import 'package:flutter/material.dart';
import 'package:catalogapp/utils/drawer.dart';
class Homepage extends StatelessWidget {
  int days=3;
  String name="Abhui";
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white
        ),

        title: Text('Shopping APP',
        style: TextStyle(color: 
        Colors.white,fontSize: 25,fontWeight: FontWeight.w700),),
        elevation: 20,
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        // shape:RoundedRectangleBorder(
        //     borderRadius: BorderRadius.all(
        //       Radius.circular(20)
        //     )
        // )
        ),
        body: Center(
          child: Container(
            child: Text("Welcome to catalog app  new Project day $days by $name"),
            ),
        ),
        drawer: Mydraw(),
      );
  }
}
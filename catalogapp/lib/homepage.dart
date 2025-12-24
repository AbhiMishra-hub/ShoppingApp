import 'package:flutter/material.dart';
class Homepage extends StatelessWidget {
  int days=3;
  String name="Abhui";
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping APP'),
        centerTitle: true,
        // backgroundColor: Colors.amberAccent[400],
        shape:RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(20)
            )
        )
        ),
        body: Center(
          child: Container(
            child: Text("Welcome to catalog app  new Project day $days by $name"),
            ),
        ),
        drawer: Drawer(),
      );
  }
}
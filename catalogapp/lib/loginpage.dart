import 'package:flutter/material.dart';
class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child:Column(
        children: [
          Image.asset("assets/images/undraw_access-account_aydp.png",
          width: 300,
          fit: BoxFit.scaleDown,),

        SizedBox(height: 10,),

          Text("Welcome",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: Colors.deepPurpleAccent
          ),),

        SizedBox(height: 20,),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0,horizontal: 500),
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  hintText:"Enter UserName",
                  labelText: "Username"
                ),
              ),
              
              TextFormField(
                decoration: InputDecoration(
                  hintText:"Enter Password",
                  labelText: "Password"
                ),
                obscureText: true,  //to hide password
              ),
              SizedBox(height: 20,),


              ElevatedButton(
              onPressed:(){} ,
              style: TextButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                // enabledMouseCursor:MouseCursor.uncontrolled,
              ),
              child: Text("Login"),
              )
            ],
          ),
        )




        ],
      )
    );
  }
}
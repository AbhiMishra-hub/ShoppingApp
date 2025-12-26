import 'package:flutter/material.dart';
class Mydraw extends StatelessWidget {
  const Mydraw({super.key});

  @override
  Widget build(BuildContext context) {
    final finalurl = "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcThATviDQ1vesXl-BetfFbFIu0P4onbQ0heaw&s";
    return Container(
      child: Drawer(
        
        elevation: 25,
        backgroundColor: Colors.deepPurpleAccent,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              margin: EdgeInsets.zero,
              padding: EdgeInsets.zero,
              child: Container(
                color: Colors.deepPurpleAccent,
                child: UserAccountsDrawerHeader
                (decoration: BoxDecoration(
                  color: Colors.deepPurpleAccent
                  ),
                margin: EdgeInsets.zero,
                accountName:Text("abhiii"),
                accountEmail:Text("abc@123gmail.com"),
                currentAccountPicture: CircleAvatar(
                    backgroundImage: NetworkImage(finalurl),
                ),
                  ),
              )
            ),
            ListTile(
              leading: Icon(Icons.home,color: Colors.white, size: 35,),
              title: Text("Home", style: TextStyle(
                color:Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700
              ),),
            ),

            ListTile(
              leading: Icon(Icons.person,color:  Colors.white, size: 35,),
              title: Text("Profile", style: TextStyle(
                color:Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700
              ),),
            ),

            ListTile(
              leading: Icon(Icons.help,color: Colors.white, size: 35,),
              title: Text("Help", style: TextStyle(
                color:Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700
              ),),
            ),

            ListTile(
              leading: Icon(Icons.settings,color: Colors.white, size: 35,),
              title: Text("Setting", style: TextStyle(
                color:Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700
              ),),
            )
          ],
        ),
      ),
    );
  }
}
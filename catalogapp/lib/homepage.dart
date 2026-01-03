import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:catalogapp/homeWidgets/catalog_list.dart';
import 'package:catalogapp/models/catalog.dart';
import 'package:catalogapp/utils/drawer.dart';
// import 'package:catalogapp/widgetss/productWidget.dart';
class Homepage extends StatefulWidget {
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int days=3;

  String name="Abhui";
  @override
  void initState(){
    super.initState();
    loadData();
  }

    loadData()async {
      // await Future.delayed(Duration(seconds: 5));
     var catalogJson= await rootBundle.loadString("assets/files/catalog.json");
   var Decode=jsonDecode(catalogJson);
   var prod=Decode["products"];
  //  print(prod);
   catalogmodel.products=List.from(prod)
        .map<Item>((e)=>Item.fromMap(e))
        .toList();
   setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () {Navigator.pushNamed(context,"/cart");},
      
      backgroundColor: Color.fromARGB(255, 12, 15, 72),
      child: Icon(Icons.shopping_cart_outlined,color: Colors.white,size: 30,),
      ),
      appBar: AppBar(
        title: Text('Shopping ',
        style: TextStyle(
          color: Colors.white
              ),
            )    
          ),

        body: SafeArea(
          child: Container(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                  Text('Trending Products',style: TextStyle(fontSize: 22,fontWeight: FontWeight.w600,),),
                  if(catalogmodel.products.isNotEmpty)
                    Expanded(child: CatalogList())
                  else 
                  Center(child: CircularProgressIndicator())
              ],
            ),
          )
        ),
        drawer: Mydraw(),
      );
  }
}

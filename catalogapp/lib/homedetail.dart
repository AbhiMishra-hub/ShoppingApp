import 'package:flutter/material.dart';

import 'package:catalogapp/models/catalog.dart';
class homedetail extends StatelessWidget {
  
  final Item catalog;
  const homedetail ({Key? key,required this.catalog}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
    return  Scaffold(
      bottomNavigationBar:Container(
        color: Colors.white,
        padding: const EdgeInsets.only(left: 20,right: 20,bottom: 15),
        child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "\$${catalog.price}",
                          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                        ),
        
                        ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(const Color.fromARGB(255, 12, 15, 72))
                          ),
                          onPressed: () {},
                          child: Text("Buy",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700,fontSize: 20),),
                        )
                      ],
                    ),
      ),
      appBar: AppBar(
        backgroundColor:Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(
          color: Colors.black
        ),
      ),
      body: Container(
        padding: EdgeInsets.only(top: 10),
          color: Colors.white,
          child:Center(
            child: Column(
              children: [
                  Hero(
                    tag: Key(catalog.id.toString()),
                    child: Image.network(catalog.img)
                    ),
                  Text(catalog.name,style: TextStyle(fontSize: 30,fontWeight: FontWeight.w600)),
                  Text(catalog.desc.toString(),style: TextStyle(fontSize: 19),),

              ],
            ),
          ),
        ),
    ); 
  }
}

import 'package:catalogapp/homedetail.dart';
import 'package:flutter/material.dart';
import 'package:catalogapp/models/catalog.dart';
class catalogitem extends StatelessWidget {

  final Item catalog ; 
  const catalogitem({Key? key, required this.catalog}) :  super(key: key);

  @override
   Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: InkWell(
                  onTap: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context)=>homedetail(catalog: catalog)));
                  },
                
      child: Card(
        // color: Colors.amber,
        margin: EdgeInsets.symmetric(vertical: 8),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            spacing: 25,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                
                  child: Hero(
                    tag: Key(catalog.id.toString()),
                    child: Image.network(
                      catalog.img,
                      height: 80,
                      width: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                
              ),
      
         
      
              // Product Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
      
                    Text(
                      catalog.name,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
      
                    SizedBox(height: 4),
      
                    Text(
                      catalog.desc,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
      
                    SizedBox(height: 9),
      
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "\$${catalog.price}",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
      
                        ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(const Color.fromARGB(255, 12, 15, 72))
                          ),
                          onPressed: () {},
                          child: Text("Buy",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700),),
                        )
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      )
    );
}
}

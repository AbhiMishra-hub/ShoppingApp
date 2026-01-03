import 'package:flutter/material.dart';
import 'package:catalogapp/models/catalog.dart';
class ProductWidget extends StatelessWidget {
  // const ProductWidget({super.key});
  final Item item;

  const ProductWidget({Key? key, required this.item}):assert(item!=null),super(key: key);
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.0,
      child: ListTile(
        leading: Image.network(item.img),
        title: Text(item.name),
        subtitle: Text(item.desc),
        trailing: Text("\$ ${item.price}",
        style: TextStyle(
          fontSize:20
        ),),
        
      ),
    );
  }
}
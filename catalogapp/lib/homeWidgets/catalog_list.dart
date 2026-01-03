import 'package:flutter/material.dart';
import 'package:catalogapp/models/catalog.dart';
import 'package:catalogapp/homeWidgets/catalog_items.dart';
class CatalogList extends StatelessWidget {
  const CatalogList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: catalogmodel.products.length,
      itemBuilder: (context, index) {
      final catalog=catalogmodel.products[index];
        return catalogitem(catalog: catalog,);
      },
    );
  }
}

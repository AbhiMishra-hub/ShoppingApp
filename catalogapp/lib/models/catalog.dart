import 'dart:convert';

class catalogmodel{
 static  List<Item> products=[];
}


class Item {
  final String id;
  final String name;
  final String desc;
  final num price;
  final String color;
  final String img;

  Item({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.color,
    required this.img,
  });


// decoding the json data


  Item copyWith({
    String? id,
    String? name,
    String? desc,
    num? price,
    String? color,
    String? img,
  }) {
    return Item(
      id: id ?? this.id,
      name: name ?? this.name,
      desc: desc ?? this.desc,
      price: price ?? this.price,
      color: color ?? this.color,
      img: img ?? this.img,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'desc': desc,
      'price': price,
      'color': color,
      'img': img,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
   return Item(
      id: map["id"].toString(),
      name: map["name"] ?? "",
      desc: map["desc"] ?? "",
      price: map["price"] ?? 0,
      color: map["color"] ?? "",
      img: map["img"] ?? map["image"] ?? ""

    );
  }
}
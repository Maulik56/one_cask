import 'dart:convert';

import 'package:equatable/equatable.dart';

class CollectionItem extends Equatable {
  const CollectionItem({
    required this.id,
    required this.name,
    required this.distillery,
    required this.age,
    required this.region,
    required this.cask,
    required this.abv,
    required this.price,
    required this.description,
    required this.tastingNotes,
    this.image,
    this.country,
    this.type,
    this.filled,
    this.bottled,
    this.size,
    this.finish,
  });

  factory CollectionItem.fromJson(Map<String, dynamic> json) {
    return CollectionItem(
      id: json['id'] as String,
      name: json['name'] as String,
      distillery: json['distillery'] as String,
      age: (json['age'] as num).toInt(),
      region: json['region'] as String,
      cask: json['cask'] as String,
      abv: (json['abv'] as num).toDouble(),
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String,
      tastingNotes: (json['tastingNotes'] as List).map((e) => e.toString()).toList(),
      image: json['image'] as String?,
      country: json['country'] as String?,
      type: json['type'] as String?,
      filled: json['filled'] as String?,
      bottled: json['bottled'] as String?,
      size: json['size'] as String?,
      finish: json['finish'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'distillery': distillery,
        'age': age,
        'region': region,
        'cask': cask,
        'abv': abv,
        'price': price,
        'description': description,
        'tastingNotes': tastingNotes,
        'image': image,
        'country': country,
        'type': type,
        'filled': filled,
        'bottled': bottled,
        'size': size,
        'finish': finish,
      };

  static List<CollectionItem> listFromJson(String jsonStr) {
    final data = json.decode(jsonStr) as List<dynamic>;
    return data.map((e) => CollectionItem.fromJson(e as Map<String, dynamic>)).toList();
  }

  final String id;
  final String name;
  final String distillery;
  final int age;
  final String region;
  final String cask;
  final double abv;
  final double price;
  final String description;
  final List<String> tastingNotes;
  final String? image;
  final String? country;
  final String? type;
  final String? filled;
  final String? bottled;
  final String? size;
  final String? finish;

  @override
  List<Object?> get props => [
        id,
        name,
        distillery,
        age,
        region,
        cask,
        abv,
        price,
        description,
        tastingNotes,
        image,
        country,
        type,
        filled,
        bottled,
        size,
        finish,
      ];
}


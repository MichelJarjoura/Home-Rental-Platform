import 'package:airbnb_v1/models/user_model.dart';

class Apartment {
  final int id;
  final String title;
  final String description;
  final int totalArea;
  final double pricePerDay;
  final double pricePerMonth;
  final String state;
  final String city;
  final String street;
  final int buildingNumber;
  final int level;
  final bool isAvailable;
  final int ownerID;
  final List<String> imagePaths;

  Apartment({
    required this.id,
    required this.title,
    required this.description,
    required this.totalArea,
    required this.pricePerDay,
    required this.pricePerMonth,
    required this.state,
    required this.city,
    required this.street,
    required this.buildingNumber,
    required this.level,
    required this.isAvailable,
    required this.ownerID,
    required this.imagePaths,

  });

  factory Apartment.fromJson(Map<String, dynamic> json) {
    return Apartment(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      totalArea: int.parse(json['total_area'].toString()),
      pricePerDay: (json['price_per_day'] as num).toDouble(),
      pricePerMonth: (json['price_per_month'] as num).toDouble(),
      state: json['state'],
      city: json['city'],
      street: json['street'],
      buildingNumber: int.parse(json['building_number'].toString()),
      level: int.parse(json['level'].toString()),
      isAvailable: json['is_available'] == 1,
      ownerID: json['owner_id'],
      imagePaths: (json['images'] as List)
          .map((img) => img['image_path'] as String)
          .toList(),
    );
  }

  @override
  String toString() {
    return 'Apartment{id: $id, title: $imagePaths[1],}';
  }
}

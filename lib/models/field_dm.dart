import 'package:yalla_nel3ab/models/sport_dm.dart';

class FieldDm {
  final String id;
  final String name;
  final String description;
  final List<String>? images;
  final String? facilities;
  // Location
  final String address;
  final double latitude;
  final double longitude;
  // rating
  // owner
  // Today's slots
  final String sport;
  final String area;
  final double price;
  final Sports kind;

  const FieldDm({
    required this.id,
    required this.name,
    required this.description,
    this.images,
    this.facilities,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.sport,
    required this.area,
    required this.price,
    required this.kind,
  });
}

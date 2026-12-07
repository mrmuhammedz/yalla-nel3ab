import 'package:yalla_nel3ab/models/field_dm.dart';
import 'package:yalla_nel3ab/models/sport_dm.dart';

abstract final class MockFields {
  static const List<FieldDm> all = [
    FieldDm(
      name: 'Camp Nou Mini Pitch',
      sport: 'Football',
      area: 'Maadi',
      price: 'EGP 350/hr',
      kind: Sports.football,
    ),
    FieldDm(
      name: 'Smash Padel Club',
      sport: 'Padel',
      area: 'Zamalek',
      price: 'EGP 280/hr',
      kind: Sports.padel,
    ),
  ];
}

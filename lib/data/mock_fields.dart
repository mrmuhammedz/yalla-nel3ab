import 'package:yalla_nel3ab/models/field_dm.dart';
import 'package:yalla_nel3ab/models/sport_dm.dart';

abstract final class MockFields {
  static const List<FieldDm> all = [
    FieldDm(
      latitude: 29.8828479,
      longitude: 30.8902831,
      id: '1',
      name: 'Camp Nou Mini Pitch',
      sport: 'Football',
      area: 'Maadi',
      price: 350,
      kind: Sports.football,
      description: '5-a-side pitch with artificial turf and floodlights.\nGreat for evening games.',
      address: '',
    ),
    FieldDm(
      latitude: 29.8828479,
      longitude: 30.8902831,
      id: '2',
      name: 'Smash Padel Club',
      sport: 'Padel',
      area: 'Zamalek',
      price: 280,
      kind: Sports.padel,
      description: '5-a-side pitch with artificial turf and floodlights.\nGreat for evening games.',
      address: '',
    ),
  ];
}

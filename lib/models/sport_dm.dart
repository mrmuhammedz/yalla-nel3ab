class SportDm {
  final Sports id;
  final String name;
  final String icon;

  const SportDm({required this.id, required this.name, required this.icon});
}

enum Sports {
  all,
  football,
  padel,
  basketball,
  volleyball,
  tennis,
  squash,
  handball,
}

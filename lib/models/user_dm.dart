enum Role { owner, player }

extension RoleValue on Role {
  String get value => name;

  static Role? fromValue(Object? value) {
    return switch (value) {
      'owner' => Role.owner,
      'player' => Role.player,
      _ => null,
    };
  }
}

class UserDm {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? photoUrl;
  final Role? role;

  const UserDm({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.photoUrl,
    this.role,
  });

  bool get needsAccountType => role == null;

  factory UserDm.fromJson(Map<String, dynamic> json) {
    return UserDm(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String?,
      photoUrl: json['photoUrl'] as String?,
      role: RoleValue.fromValue(json['role']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'photoUrl': photoUrl,
    'role': role?.value,
  };

  UserDm copyWith({Role? role}) => UserDm(
    id: id,
    name: name,
    email: email,
    phone: phone,
    photoUrl: photoUrl,
    role: role ?? this.role,
  );
}

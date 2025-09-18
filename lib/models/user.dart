enum UserRole { learner, issuer, verifier }

class User {
  final String id;
  final String name;
  final String? did;
  final String? walletAddress;
  final UserRole role;

  const User({
    required this.id,
    required this.name,
    required this.role,
    this.did,
    this.walletAddress,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      role: UserRole.values.firstWhere(
        (r) => r.name == (json['role'] as String),
        orElse: () => UserRole.learner,
      ),
      did: json['did'] as String?,
      walletAddress: json['walletAddress'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'role': role.name,
        'did': did,
        'walletAddress': walletAddress,
      };
}



enum UserRole { user, admin }

class UserProfile {
  final String id;
  final String name;
  final String email;
  final String phone;
  final UserRole role;
  final String avatarUrl;
  final List<UserDocument> documents;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.avatarUrl,
    required this.documents,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    UserRole? role,
    String? avatarUrl,
    List<UserDocument>? documents,
  }) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      documents: documents ?? this.documents,
    );
  }
}

class UserDocument {
  final String id;
  final String title;
  final String type;
  final DateTime uploadedAt;

  const UserDocument({
    required this.id,
    required this.title,
    required this.type,
    required this.uploadedAt,
  });
}

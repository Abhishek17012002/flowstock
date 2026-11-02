// models/registration_model.dart
class Registration {
  final String id; // same as auth.users.id
  final String userId;
  final String fullName;
  final String phoneNumber;
  final DateTime? createdAt;

  const Registration({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.phoneNumber,
    this.createdAt,
  });

  factory Registration.fromMap(Map<String, dynamic> map) {
    return Registration(
      id: map['id'] as String,
      userId: map['user id'] as String,
      fullName: map['full name'] as String,
      phoneNumber: map['phone number'] as String,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }

  // created_at is omitted because the database sets it by default
  Map<String, dynamic> toMap() => {
        'id': id,
        'user id': userId,
        'full name': fullName,
        'phone number': phoneNumber,
      };

  Registration copyWith({String? userId, String? fullName, String? phoneNumber}) {
    return Registration(
      id: id,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      createdAt: createdAt,
    );
  }
}
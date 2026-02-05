class UserModel {
  final int id;
  final String firstName;
  final String lastName;
  final String? email;
   String personalPhoto;
  final DateTime birthDate;
  final String phone;
  final bool isApproved;
  final String role;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.email,
    required this.personalPhoto,
    required this.birthDate,
    required this.phone,
    required this.isApproved,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
  });

  // From JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      personalPhoto: json['personal_photo'] ?? '',
      birthDate: DateTime.parse(json['birth_date']),
      phone: json['phone'],
      isApproved: json['is_approved'],
      role: json['role'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'personal_photo': personalPhoto,
      'birth_date': birthDate.toIso8601String(),
      'phone': phone,
      'is_approved': isApproved,
      'role': role,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}

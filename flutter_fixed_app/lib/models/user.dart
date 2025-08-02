class User {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String? address;
  final String? city;
  final String? country;
  final String? postalCode;
  final bool isAdmin;

  const User({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    this.address,
    this.city,
    this.country,
    this.postalCode,
    this.isAdmin = false,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'],
      address: json['address'],
      city: json['city'],
      country: json['country'],
      postalCode: json['postalCode'],
      isAdmin: json['isAdmin'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'address': address,
      'city': city,
      'country': country,
      'postalCode': postalCode,
      'isAdmin': isAdmin,
    };
  }

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? phone,
    String? address,
    String? city,
    String? country,
    String? postalCode,
    bool? isAdmin,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      country: country ?? this.country,
      postalCode: postalCode ?? this.postalCode,
      isAdmin: isAdmin ?? this.isAdmin,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, email: $email, name: $name, isAdmin: $isAdmin)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.email == email &&
        other.name == name &&
        other.phone == phone &&
        other.address == address &&
        other.city == city &&
        other.country == country &&
        other.postalCode == postalCode &&
        other.isAdmin == isAdmin;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        email.hashCode ^
        name.hashCode ^
        phone.hashCode ^
        address.hashCode ^
        city.hashCode ^
        country.hashCode ^
        postalCode.hashCode ^
        isAdmin.hashCode;
  }
}

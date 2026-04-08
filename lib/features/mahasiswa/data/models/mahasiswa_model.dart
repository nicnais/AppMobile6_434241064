class MahasiswaModel {
  final int id;
  final String name;
  final String username;
  final String email;
  final MahasiswaAddress address;
  final String phone;
  final String website;

  MahasiswaModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.address,
    required this.phone,
    required this.website,
  });

  factory MahasiswaModel.fromJson(Map<String, dynamic> json) {
    return MahasiswaModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      address: MahasiswaAddress.fromJson(json['address'] ?? {}),
      phone: json['phone'] ?? '',
      website: json['website'] ?? '',
    );
  }
}

class MahasiswaAddress {
  final String street;
  final String city;
  final String zipcode;

  MahasiswaAddress({
    required this.street,
    required this.city,
    required this.zipcode,
  });

  factory MahasiswaAddress.fromJson(Map<String, dynamic> json) {
    return MahasiswaAddress(
      street: json['street'] ?? '',
      city: json['city'] ?? '',
      zipcode: json['zipcode'] ?? '',
    );
  }
}
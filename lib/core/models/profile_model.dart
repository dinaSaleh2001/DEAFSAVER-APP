// ignore_for_file: public_member_api_docs, sort_constructors_first
class ProfileModel {
  final String? phone;
  final String? image;
  final String? country;
  final String? address;
  final bool? isVolunteer;

  final String? email;
  final String? name;

  ProfileModel({
    this.phone,
    this.image,
    this.country,
    this.address,
    this.isVolunteer,
    this.email,
    this.name,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      phone: json['phone'],
      // image: json['image'],
      country: json['country'],
      address: json['adress'],
      isVolunteer: json['is_volunteer'],
      email: json['email'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'image': image,
      'country': country,
      'adress': address,
      'is_volunteer': isVolunteer,
      "slug": name,
    };
  }

  ProfileModel copyWith({
    String? phone,
    String? image,
    String? country,
    String? address,
    bool? isVolunteer,
    String? email,
    String? name,
  }) {
    return ProfileModel(
      phone: phone ?? this.phone,
      image: image ?? this.image,
      country: country ?? this.country,
      address: address ?? this.address,
      isVolunteer: isVolunteer ?? this.isVolunteer,
      email: email ?? this.email,
      name: name ?? this.name,
    );
  }
}

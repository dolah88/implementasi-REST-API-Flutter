class UserProfile {
  final String fullName;
  final String email;
  final String phone;
  final String country;
  final String pictureLarge;
  final String pictureThumb;

  const UserProfile({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.country,
    required this.pictureLarge,
    required this.pictureThumb,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as Map<String, dynamic>;
    final location = json['location'] as Map<String, dynamic>;
    final picture = json['picture'] as Map<String, dynamic>;

    return UserProfile(
      fullName: '${name['first']} ${name['last']}',
      email: json['email'] as String,
      phone: json['phone'] as String,
      country: location['country'] as String,
      pictureLarge: picture['large'] as String,
      pictureThumb: picture['thumbnail'] as String,
    );
  }
}

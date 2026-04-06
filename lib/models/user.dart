class UserModel {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final String bio;
  final String location;
  final double rating;
  final int reviewCount;
  final int listingCount;
  final int salesCount;
  final bool isVerified;
  final DateTime joinedAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    required this.bio,
    required this.location,
    required this.rating,
    required this.reviewCount,
    required this.listingCount,
    required this.salesCount,
    required this.isVerified,
    required this.joinedAt,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    String? bio,
    String? location,
    double? rating,
    int? reviewCount,
    int? listingCount,
    int? salesCount,
    bool? isVerified,
    DateTime? joinedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      location: location ?? this.location,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      listingCount: listingCount ?? this.listingCount,
      salesCount: salesCount ?? this.salesCount,
      isVerified: isVerified ?? this.isVerified,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

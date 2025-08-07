class Ground {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double pricePerHour;
  final String location;
  final double latitude;
  final double longitude;
  final List<String> amenities;
  final bool isAvailable;
  final double rating;
  final int reviewCount;

  Ground({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.pricePerHour,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.amenities,
    this.isAvailable = true,
    this.rating = 0.0,
    this.reviewCount = 0,
  });

  factory Ground.fromMap(Map<String, dynamic> map) {
    return Ground(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      pricePerHour: (map['pricePerHour'] ?? 0.0).toDouble(),
      location: map['location'] ?? '',
      latitude: (map['latitude'] ?? 0.0).toDouble(),
      longitude: (map['longitude'] ?? 0.0).toDouble(),
      amenities: List<String>.from(map['amenities'] ?? []),
      isAvailable: map['isAvailable'] ?? true,
      rating: (map['rating'] ?? 0.0).toDouble(),
      reviewCount: map['reviewCount'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'pricePerHour': pricePerHour,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'amenities': amenities,
      'isAvailable': isAvailable,
      'rating': rating,
      'reviewCount': reviewCount,
    };
  }
}

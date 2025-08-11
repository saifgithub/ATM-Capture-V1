class AtmLocation {
  final int id;
  final String modelName;
  final double latitude;
  final double longitude;
  final double aspectRatio;

  const AtmLocation({
    required this.id,
    required this.modelName,
    required this.latitude,
    required this.longitude,
    required this.aspectRatio,
  });

  factory AtmLocation.fromJson(Map<String, dynamic> json) {
    return AtmLocation(
      id: json['id'] as int,
      modelName: json['modelName'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      aspectRatio: (json['aspectRatio'] as num).toDouble(),
    );
  }
}

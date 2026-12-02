class POI {
  final String id;
  final String name;
  final String category; // flower, tree, rock, landmark, history, water, etc.
  final double latitude;
  final double longitude;
  final String? description;
  final String? rarity;

  POI({
    required this.id,
    required this.name,
    required this.category,
    required this.latitude,
    required this.longitude,
    this.description,
    this.rarity,
  });
}

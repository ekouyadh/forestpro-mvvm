class PlantingEntry {
  final String id;
  final DateTime date;
  final String terrain;
  final String sector;
  final String plantType;
  final int cassettes;
  final int plants;
  final double pricePerPlant;
  final String currency;

  PlantingEntry({
    required this.id,
    required this.date,
    required this.terrain,
    required this.sector,
    required this.plantType,
    required this.cassettes,
    required this.plants,
    required this.pricePerPlant,
    required this.currency,
  });

  double get totalSalary => plants * pricePerPlant;

  Map<String, dynamic> toMap() => {
    'id': id,
    'date': date.toIso8601String(),
    'terrain': terrain,
    'sector': sector,
    'plantType': plantType,
    'cassettes': cassettes,
    'plants': plants,
    'pricePerPlant': pricePerPlant,
    'currency': currency,
  };

  factory PlantingEntry.fromMap(Map map) => PlantingEntry(
    id: map['id'] as String,
    date: DateTime.parse(map['date'] as String),
    terrain: map['terrain'] as String,
    sector: map['sector'] as String,
    plantType: map['plantType'] as String,
    cassettes: map['cassettes'] as int,
    plants: map['plants'] as int,
    pricePerPlant: (map['pricePerPlant'] as num).toDouble(),
    currency: map['currency'] as String,
  );
}

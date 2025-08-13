class Item {
  final int id;
  final String title;
  final String description;
  final double pickupLat;
  final double pickupLng;
  final double deliveryLat;
  final double deliveryLng;

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.pickupLat,
    required this.pickupLng,
    required this.deliveryLat,
    required this.deliveryLng,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      pickupLat: json['pickupLat'],
      pickupLng: json['pickupLng'],
      deliveryLat: json['deliveryLat'],
      deliveryLng: json['deliveryLng'],
    );
  }
}

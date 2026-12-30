class EventModel {
  const EventModel({
    required this.name,
    required this.category,
    required this.date,
    required this.location,
    required this.price,
    required this.image,
  });

  final String name;
  final String category;
  final String date;
  final String location;
  final String price;
  final String image;

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      name: json['name'] as String,
      category: json['category'] as String,
      date: json['date'] as String,
      location: json['location'] as String,
      price: json['price'] as String,
      image: json['image'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'category': category,
      'date': date,
      'location': location,
      'price': price,
      'image': image,
    };
  }

  EventModel copyWith({
    String? name,
    String? category,
    String? date,
    String? location,
    String? price,
    String? image,
  }) {
    return EventModel(
      name: name ?? this.name,
      category: category ?? this.category,
      date: date ?? this.date,
      location: location ?? this.location,
      price: price ?? this.price,
      image: image ?? this.image,
    );
  }
}

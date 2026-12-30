import 'package:flutter_test/flutter_test.dart';

import 'package:eventify_project/models/event_model.dart';

void main() {
  const event = EventModel(
    name: 'Summer Festival',
    category: 'Festival',
    date: 'Jan 10, 2027',
    location: 'Lalitpur',
    price: 'Rs. 1500',
    image: 'festival.jpg',
  );

  test('copyWith updates selected fields and preserves the rest', () {
    final updated = event.copyWith(name: 'Winter Festival', price: 'Free');

    expect(updated.name, 'Winter Festival');
    expect(updated.price, 'Free');
    expect(updated.category, event.category);
    expect(updated.date, event.date);
    expect(updated.location, event.location);
    expect(updated.image, event.image);
  });

  test('JSON conversion preserves every event field', () {
    expect(EventModel.fromJson(event.toJson()).toJson(), event.toJson());
  });
}

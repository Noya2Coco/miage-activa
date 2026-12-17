import 'package:activa/activities/activity_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ignore une activité mal formée au lieu de bloquer la liste', () {
    final valid = tryParseActivity('ok', {
      'title': 'Randonnée',
      'category': 'Nature',
      'location': 'Annecy',
      'maxParticipants': 10,
      'price': 12,
      'imageUrl': 'https://example.com/image.jpg',
    });
    expect(valid?.title, 'Randonnée');

    final invalid = tryParseActivity('ko', {
      'title': 'Prix en texte',
      'category': 'Nature',
      'location': 'Annecy',
      'maxParticipants': 10,
      'price': 'douze',
      'imageUrl': 'https://example.com/image.jpg',
    });
    expect(invalid, isNull);
  });
}

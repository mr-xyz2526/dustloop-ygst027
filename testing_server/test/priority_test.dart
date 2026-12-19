import 'package:testing_server/src/dustloop/priority.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 20);
  test(
    'obstruction, dust and a school increase priority with an explanation score',
    () {
      expect(
        PriorityScorer.score('obstruction,dust', 'Near a school', now, now),
        85,
      );
    },
  );
  test('age raises priority but never exceeds 100', () {
    expect(
      PriorityScorer.score(
        'obstruction,dust',
        'Near a school',
        now.subtract(const Duration(days: 20)),
        now,
      ),
      100,
    );
  });
  test('a small ordinary report remains in the review range', () {
    expect(PriorityScorer.score('', 'Small pile', now, now), 20);
  });
  test('large pile in a busy area raises exposure and severity', () {
    expect(
      PriorityScorer.score('', 'Large pile beside a busy road', now, now),
      45,
    );
  });
}

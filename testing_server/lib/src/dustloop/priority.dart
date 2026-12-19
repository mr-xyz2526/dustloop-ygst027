import 'dart:math';

class PriorityScorer {
  static int score(
    String flags,
    String description,
    DateTime reportedAt,
    DateTime now,
  ) {
    var score = 20;
    if (flags.contains('obstruction')) score += 30;
    if (flags.contains('dust')) score += 20;
    if (flags.contains('ewaste')) score += 15;
    final text = description.toLowerCase();
    if (text.contains('large') || text.contains('truckload')) score += 15;
    if (text.contains('busy')) score += 10;
    if (text.contains('school') || text.contains('hospital')) score += 15;
    score += min(20, max(0, now.difference(reportedAt).inHours ~/ 6));
    return min(100, score);
  }
}

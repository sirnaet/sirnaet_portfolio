import 'package:flutter_test/flutter_test.dart';
import 'package:sirnaet_portfolio/content.dart';

void main() {
  test('every project has a title, summary and tags', () {
    for (final project in projects) {
      expect(project.title, isNotEmpty);
      expect(project.summary, isNotEmpty);
      expect(project.tags, isNotEmpty);
    }
  });

  test('every experience has a title, organization and summary', () {
    for (final experience in experiences) {
      expect(experience.title, isNotEmpty);
      expect(experience.organization, isNotEmpty);
      expect(experience.summary, isNotEmpty);
    }
  });
}

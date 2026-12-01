import 'package:flutter_test/flutter_test.dart';
import 'package:lab07_destini/story_brain.dart';

void main() {
  test('All story paths end and restart correctly', () {
    for (final path in [
      [1, 1],
      [1, 2],
      [2, 1],
      [2, 2],
    ]) {
      final brain = StoryBrain();
      final opening = brain.current.title;
      for (final choice in path) {
        brain.choose(choice);
      }
      expect(brain.current.isEnding, isTrue);
      brain.choose(1);
      expect(brain.current.title, opening);
      expect(brain.current.isEnding, isFalse);
    }
  });
}

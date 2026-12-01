class Story {
  const Story(
    this.title,
    this.choice1,
    this.nextStory1, [
    this.choice2 = '',
    this.nextStory2 = 0,
  ]);
  final String title;
  final String choice1;
  final int nextStory1;
  final String choice2;
  final int nextStory2;
  bool get isEnding => choice2.isEmpty;
}

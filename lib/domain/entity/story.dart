class Story{
  final String by;
  final int? descendants;
  final int id;
  final List<int>? kids;
  final int score;
  final int time;
  final String title;
  final String type;
  final String? url;

  const Story(
      this.by,
      this.descendants,
      this.id,
      this.kids,
      this.score,
      this.time,
      this.title,
      this.type,
      this.url
      );
}

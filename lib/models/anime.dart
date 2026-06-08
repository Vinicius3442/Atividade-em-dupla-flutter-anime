class Anime {
  final String id;
  final String title;
  final String coverUrl;

  Anime({
    required this.id,
    required this.title,
    required this.coverUrl,
  });

  factory Anime.fromJson(Map<String, dynamic> json) {
    return Anime(
      id: json['id'] as String,
      title: json['title'] as String,
      coverUrl: json['cover_url'] as String,
    );
  }
}

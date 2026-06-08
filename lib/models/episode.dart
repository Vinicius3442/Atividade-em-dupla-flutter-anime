class Episode {
  final String id;
  final String animeId;
  final String animeTitle;
  final int episodeNumber;
  final String description;
  final String coverUrl;
  bool isFavorite;
  int favoriteCount;

  Episode({
    required this.id,
    required this.animeId,
    required this.animeTitle,
    required this.episodeNumber,
    required this.description,
    required this.coverUrl,
    this.isFavorite = false,
    this.favoriteCount = 0,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id'] as String,
      animeId: json['anime_id'] as String,
      animeTitle: json['animes']?['title'] as String? ?? 'Desconhecido',
      episodeNumber: json['episode_number'] as int,
      description: json['description'] as String? ?? '',
      coverUrl: json['cover_url'] as String,
    );
  }
}

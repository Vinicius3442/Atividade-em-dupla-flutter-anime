import '../models/anime.dart';
import '../models/episode.dart';
import '../models/user.dart';

class MockData {
  static final UserProfile currentUser = UserProfile(
    id: 'u1',
    name: 'Otaku Master',
    username: '@otakumaster',
    bio: 'Anime enthusiast and manga collector. Love shounen and isekai.',
    profilePictureUrl: 'https://picsum.photos/seed/profile/200/200',
    watchedCount: 342,
    followersCount: 1050,
    followingCount: 120,
  );

  static final List<Anime> trendingAnimes = [
    Anime(
      id: 'a1',
      title: 'Jujutsu Kaisen',
      coverUrl: 'https://picsum.photos/seed/jujutsu/300/400',
    ),
    Anime(
      id: 'a2',
      title: 'Demon Slayer',
      coverUrl: 'https://picsum.photos/seed/demon/300/400',
    ),
    Anime(
      id: 'a3',
      title: 'Solo Leveling',
      coverUrl: 'https://picsum.photos/seed/solo/300/400',
    ),
    Anime(
      id: 'a4',
      title: 'Attack on Titan',
      coverUrl: 'https://picsum.photos/seed/titan/300/400',
    ),
    Anime(
      id: 'a5',
      title: 'One Piece',
      coverUrl: 'https://picsum.photos/seed/onepiece/300/400',
    ),
  ];

  static final List<Episode> recentEpisodes = [
    Episode(
      id: 'e1',
      animeId: 'a3',
      animeTitle: 'Solo Leveling',
      episodeNumber: 12,
      description: 'Arise. The final battle begins as Jinwoo faces the true enemy.',
      coverUrl: 'https://picsum.photos/seed/solo/400/200',
      isFavorite: false,
      favoriteCount: 15430,
    ),
    Episode(
      id: 'e2',
      animeId: 'a1',
      animeTitle: 'Jujutsu Kaisen',
      episodeNumber: 47,
      description: 'Shibuya Incident arc reaches its climax. The battle of the strongest.',
      coverUrl: 'https://picsum.photos/seed/jujutsu/400/200',
      isFavorite: true,
      favoriteCount: 22100,
    ),
    Episode(
      id: 'e3',
      animeId: 'a2',
      animeTitle: 'Demon Slayer',
      episodeNumber: 55,
      description: 'Swordsmith Village Arc conclusion. Nezuko makes a sacrifice.',
      coverUrl: 'https://picsum.photos/seed/demon/400/200',
      isFavorite: false,
      favoriteCount: 18900,
    ),
    Episode(
      id: 'e4',
      animeId: 'a5',
      animeTitle: 'One Piece',
      episodeNumber: 1095,
      description: 'Egghead Island. A new adventure awaits the Straw Hats.',
      coverUrl: 'https://picsum.photos/seed/onepiece/400/200',
      isFavorite: false,
      favoriteCount: 12050,
    ),
  ];

  static final List<Anime> userList = [
    trendingAnimes[0],
    trendingAnimes[1],
    trendingAnimes[3],
    trendingAnimes[4],
    Anime(
      id: 'a6',
      title: 'My Hero Academia',
      coverUrl: 'https://picsum.photos/seed/hero/300/400',
    ),
    Anime(
      id: 'a7',
      title: 'Spy x Family',
      coverUrl: 'https://picsum.photos/seed/spy/300/400',
    ),
  ];
}

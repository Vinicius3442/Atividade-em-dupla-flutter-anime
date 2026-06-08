class UserProfile {
  final String id;
  final String name;
  final String username;
  final String bio;
  final String profilePictureUrl;
  final int watchedCount;
  final int followersCount;
  final int followingCount;

  UserProfile({
    required this.id,
    required this.name,
    required this.username,
    required this.bio,
    required this.profilePictureUrl,
    required this.watchedCount,
    required this.followersCount,
    required this.followingCount,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      name: json['username'] as String, // Using username as name for now
      username: '@${json['username']}',
      bio: json['bio'] as String? ?? '',
      profilePictureUrl: json['avatar_url'] as String? ?? 'https://picsum.photos/seed/default/200',
      watchedCount: json['watched_count'] as int? ?? 0,
      followersCount: json['followers_count'] as int? ?? 0,
      followingCount: json['following_count'] as int? ?? 0,
    );
  }
}

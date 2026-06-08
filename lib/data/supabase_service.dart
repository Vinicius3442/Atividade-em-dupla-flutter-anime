import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/anime.dart';
import '../models/episode.dart';
import '../models/user.dart';

class SupabaseService {
  static final _supabase = Supabase.instance.client;

  static Future<List<Anime>> getAnimes() async {
    final response = await _supabase.from('animes').select().order('created_at');
    return response.map((data) => Anime.fromJson(data)).toList();
  }

  static Future<List<Episode>> getRecentEpisodes() async {
    final response = await _supabase
        .from('episodes')
        .select('*, animes(title)')
        .order('created_at', ascending: false)
        .limit(10);
        
    return response.map((data) => Episode.fromJson(data)).toList();
  }

  static Future<UserProfile?> getUserProfile(String userId) async {
    try {
      final response = await _supabase
          .from('profiles')
          .select()
          .eq('id', userId)
          .single();
      return UserProfile.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  static Future<List<Anime>> getUserFavorites(String userId) async {
    final response = await _supabase
        .from('user_favorites')
        .select('animes(*)')
        .eq('user_id', userId);
        
    return response.map((data) => Anime.fromJson(data['animes'])).toList();
  }

  static Future<void> toggleFavorite(String animeId, bool isAdding) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return;

    if (isAdding) {
      await _supabase.from('user_favorites').insert({
        'user_id': userId,
        'anime_id': animeId,
      });
    } else {
      await _supabase
          .from('user_favorites')
          .delete()
          .eq('user_id', userId)
          .eq('anime_id', animeId);
    }
  }
  
  static Future<bool> isFavorite(String animeId) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return false;

    final response = await _supabase
        .from('user_favorites')
        .select()
        .eq('user_id', userId)
        .eq('anime_id', animeId);
        
    return response.isNotEmpty;
  }
}

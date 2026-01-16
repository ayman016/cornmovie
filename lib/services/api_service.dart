import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/anime_model.dart';

class ApiService {
  static const String baseUrl = "https://api.jikan.moe/v4";

  // جلب Trending
  Future<List<Anime>> getTrendingAnime() async {
    final url = Uri.parse('$baseUrl/top/anime');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return (data['data'] as List).map((e) => Anime.fromJson(e)).toList();
      }
    } catch (e) { print("Error Trending: $e"); }
    return [];
  }

  // جلب تفاصيل الأنمي (القصة فقط)
  Future<Map<String, dynamic>> getAnimeDetails(String animeId) async {
    final url = Uri.parse('$baseUrl/anime/$animeId');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return json.decode(response.body)['data'];
    }
    return {};
  }

  // دالة جديدة: جلب قائمة الحلقات بصح
  Future<List<dynamic>> getAnimeEpisodes(String animeId) async {
    final url = Uri.parse('$baseUrl/anime/$animeId/episodes');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return json.decode(response.body)['data'] as List;
    }
    return [];
  }
}
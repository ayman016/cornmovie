import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/anime_model.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // جلب قائمة الأنميات اللي رفعتي بـ Python
  Future<List<Anime>> getTrendingAnime() async {
    try {
      QuerySnapshot snapshot = await _db.collection('anime').get();
      return snapshot.docs.map((doc) {
        return Anime.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    } catch (e) {
      print("Error: $e");
      return [];
    }
  }
}
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/movie.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;
  String? get _userId => FirebaseAuth.instance.currentUser?.uid;

  Future<void> addToFavorites(Movie m) async {
    if (_userId == null) return;
    await _db.collection('users').doc(_userId).collection('favorites').doc(m.id.toString()).set({
      'id': m.id, 'title': m.title, 'poster_path': m.posterPath, 'overview': m.overview,
      'vote_average': m.voteAverage, 'release_date': m.releaseDate, 'added_at': FieldValue.serverTimestamp(),
    });
  }
  Future<void> removeFromFavorites(int id) async => _db.collection('users').doc(_userId).collection('favorites').doc(id.toString()).delete();
  Future<bool> isFavorite(int id) async => (await _db.collection('users').doc(_userId).collection('favorites').doc(id.toString()).get()).exists;
}
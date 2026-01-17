class Anime {
  final String id;
  final String title;
  final String image;
  final String synopsis;

  Anime({
    required this.id, 
    required this.title, 
    required this.image, 
    this.synopsis = "No synopsis available."
  });

  // كيحول البيانات من Firestore لـ Object
  factory Anime.fromFirestore(Map<String, dynamic> json, String docId) {
    return Anime(
      id: docId,
      title: json['title'] ?? 'No Title',
      image: json['image'] ?? '',
      synopsis: json['synopsis'] ?? 'No description available.',
    );
  }
}
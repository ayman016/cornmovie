class Anime {
  final String id;
  final String title;
  final String image;

  Anime({required this.id, required this.title, required this.image});

  factory Anime.fromJson(Map<String, dynamic> json) {
    return Anime(
      id: json['mal_id'].toString(),
      title: json['title'] ?? 'No Title',
      image: json['images']['jpg']['large_image_url'] ?? '',
    );
  }
}
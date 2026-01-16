import 'package:flutter/material.dart';
import '../models/anime_model.dart';
import '../services/api_service.dart';
import 'anime_player_screen.dart'; // تأكد أنك صايبتي هاد الملف

class DetailsScreen extends StatefulWidget {
  final Anime anime;
  const DetailsScreen({super.key, required this.anime});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // ستايل نقي للأنمي
      body: SingleChildScrollView(
        child: Column(
          children: [
            // الجزء العلوي: بوستر الأنمي وزر الرجوع
            Stack(
              children: [
                Image.network(
                  widget.anime.image,
                  height: 450,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.black54,
                    child: const BackButton(color: Colors.white),
                  ),
                ),
              ],
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: FutureBuilder(
                // كنجيبو القصة (Details) ولستة الحلقات (Episodes) فدقة وحدة
                future: Future.wait([
                  ApiService().getAnimeDetails(widget.anime.id),
                  ApiService().getAnimeEpisodes(widget.anime.id),
                ]),
                builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(color: Colors.redAccent),
                    );
                  }
                  
                  if (snapshot.hasError || !snapshot.hasData || snapshot.data![0].isEmpty) {
                    return const Center(
                      child: Text("Impossible de charger les détails.", style: TextStyle(color: Colors.white70)),
                    );
                  }

                  final details = snapshot.data![0] as Map<String, dynamic>;
                  final episodes = snapshot.data![1] as List<dynamic>;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // عنوان الأنمي
                      Text(
                        widget.anime.title,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      // قصة الأنمي (Synopsis)
                      const Text(
                        "Synopsis",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        details['synopsis'] ?? "Pas de description disponible.",
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.white70,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 30),
                      
                      // قائمة الحلقات
                      Text(
                        "Episodes (${episodes.length})",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                      ),
                      const SizedBox(height: 15),
                      
                      // بناء لستة الحلقات
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: episodes.length,
                        itemBuilder: (context, index) {
                          final ep = episodes[index];
                          return Card(
                            color: Colors.grey[900],
                            margin: const EdgeInsets.only(bottom: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ListTile(
                              leading: const Icon(
                                Icons.play_circle_fill,
                                color: Colors.redAccent,
                                size: 35,
                              ),
                              title: Text(
                                "Episode ${ep['mal_id']}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                ep['title'] ?? "No Title",
                                style: const TextStyle(color: Colors.grey, fontSize: 12),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              trailing: const Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white24,
                                size: 16,
                              ),
                            onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => AnimePlayerScreen(
        animeTitle: widget.anime.title,
        episodeNumber: ep['mal_id'], // رقم الحلقة
        animeId: widget.anime.id,    // الـ ID ديال الأنمي
      ),
    ),
  );
},
                            ),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
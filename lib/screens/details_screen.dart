import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/anime_model.dart';
import 'video_player_screen.dart'; // تأكد من الـ Import الصحيح

class DetailsScreen extends StatelessWidget {
  final Anime anime;
  const DetailsScreen({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // صورة الأنمي (Hero Image)
            Image.network(
              anime.image, 
              height: 350, 
              width: double.infinity, 
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 100),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    anime.title, 
                    style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)
                  ),
                  const SizedBox(height: 20),
                  const Text("Episodes", style: TextStyle(fontSize: 20, color: Colors.redAccent, fontWeight: FontWeight.bold)),
                  const Divider(color: Colors.redAccent),
                  
                  StreamBuilder<QuerySnapshot>(
                    // تأكدنا من سمية الـ Collection: 'animes'
                    stream: FirebaseFirestore.instance
                        .collection('animes')
                        .doc(anime.id)
                        .collection('episodes')
                        .orderBy('number') // الترتيب اللي درنا فـ Python
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.hasError) return const Text("Error loading episodes", style: TextStyle(color: Colors.white));
                      if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                      
                      final docs = snapshot.data!.docs;
                      
                      if (docs.isEmpty) return const Text("No episodes found.", style: TextStyle(color: Colors.white70));

                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: docs.length,
                        itemBuilder: (context, i) {
                          var ep = docs[i].data() as Map<String, dynamic>;
                          return Card(
                            color: Colors.grey[900],
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            child: ListTile(
                              title: Text(
                                "Episode ${ep['number']}: ${ep['title']}", 
                                style: const TextStyle(color: Colors.white)
                              ),
                              leading: const Icon(Icons.play_circle_fill, color: Colors.redAccent),
                              onTap: () {
                                Navigator.push(
                                  context, 
                                  MaterialPageRoute(
                                    builder: (c) => VideoPlayerScreen(
                                      videoUrl: ep['video_url'], // الرابط المباشر من Firebase
                                      title: ep['title'],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
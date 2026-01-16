import 'package:flutter/material.dart';
import '../models/anime_model.dart'; //
import '../services/api_service.dart'; //
import 'details_screen.dart'; //

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // ستايل داكن مناسب للأنمي
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: const Text(
          "Trending Anime", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: FutureBuilder<List<Anime>>(
        // جلب قائمة الأنميات المشهورة حالياً
        future: ApiService().getTrendingAnime(), 
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.redAccent),
            );
          }
          
          if (snapshot.hasError) {
            return const Center(
              child: Text("Error loading Anime", style: TextStyle(color: Colors.white)),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No Trending Anime found.", style: TextStyle(color: Colors.white70)),
            );
          }

          final animeList = snapshot.data!;
          
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // عرض أنميين في كل سطر
              childAspectRatio: 0.65, // قياس البوستر الطولي
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: animeList.length,
            itemBuilder: (context, index) {
              final anime = animeList[index];
              
              return GestureDetector(
                onTap: () {
                  // الانتقال لصفحة التفاصيل مع تمرير كائن Anime
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailsScreen(anime: anime),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // صورة بوستر الأنمي
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.network(
                            anime.image,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => 
                                const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                          ),
                        ),
                      ),
                      // عنوان الأنمي
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          anime.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'details_screen.dart'; // تأكد أن المسار صحيح
import 'video_player_screen.dart'; // تأكد أن المسار صحيح

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // خلفية سوداء سينمائية
      appBar: AppBar(
        title: const Text(
          "CornMovie",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple,
        elevation: 0,
      ),
      body: StreamBuilder<QuerySnapshot>(
        // 👈 كنجيبو الداتا من الـ Collection 'movies'
        stream: FirebaseFirestore.instance
            .collection('movies')
            .orderBy('last_updated', descending: true) // ترتيب حسب الأحدث
            .snapshots(),
        builder: (context, snapshot) {
          // حالة التحميل
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.redAccent),
            );
          }
          
          // إذا كانت الداتا خاوية
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "لا توجد أفلام مضافة حالياً",
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
            );
          }

          // قائمة الوثائق (التي تحتوي على كاع الأفلام)
          final docs = snapshot.data!.docs;

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            // إعدادات الشبكة (Grid)
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // جوج بوسترات فكل سطر
              childAspectRatio: 0.68, // تناسب البوستر الطولي
              crossAxisSpacing: 12, // مسافة أفقية
              mainAxisSpacing: 15, // مسافة عمودية
            ),
            itemCount: docs.length, // 👈 هنا كيتحل المشكل: كيبانو كاع الأفلام اللي لقاهوم
            itemBuilder: (context, index) {
              // تحويل الداتا لـ Map
              var movieData = docs[index].data() as Map<String, dynamic>;
              
              return GestureDetector(
                onTap: () {
                  // الانتقال لمشغل الفيديو مباشرة
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (c) => VideoPlayerScreen(
                        videoUrl: movieData['video_url'] ?? '', 
                        title: movieData['title'] ?? 'Movie',
                      ),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12), // زوايا دائرية للتصميم
                        child: Stack(
                          children: [
                            // عرض البوستر
                            Image.network(
                              movieData['image'] ?? 'https://via.placeholder.com/300x450', 
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              // في حالة فشل تحميل الصورة
                              errorBuilder: (context, error, stackTrace) => Container(
                                color: Colors.grey[900],
                                child: const Icon(Icons.movie_creation_outlined, color: Colors.white24, size: 50),
                              ),
                            ),
                            // إضافة ظل خفيف تحت العنوان (Gradient)
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 40,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // عنوان الفيلم
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        movieData['title'] ?? 'Unknown', 
                        style: const TextStyle(
                          color: Colors.white, 
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis, // لقطع النص الطويل
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
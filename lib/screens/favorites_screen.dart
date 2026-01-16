import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/anime_model.dart'; // تبديل Movie بـ Anime
import 'details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("My Favorite Anime ❤️"),
        backgroundColor: Colors.redAccent,
      ),
      body: uid == null 
        ? const Center(child: Text("Please login to see favorites", style: TextStyle(color: Colors.white)))
        : StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection('users')
                .doc(uid)
                .collection('favorites')
                .snapshots(),
            builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(color: Colors.redAccent));
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(
                  child: Text("No favorites added yet.", style: TextStyle(color: Colors.white70)),
                );
              }

              return ListView.builder(
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) {
                  var d = snapshot.data!.docs[index].data() as Map<String, dynamic>;
                  
                  // تحويل بيانات Firebase لـ Anime Model
                  Anime anime = Anime(
                    id: d['id'].toString(),
                    title: d['title'] ?? 'No Title',
                    image: d['image'] ?? '',
                  );

                  return Card(
                    color: Colors.grey[900],
                    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: Image.network(
                          anime.image, 
                          width: 50, 
                          height: 70, 
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                        ),
                      ),
                      title: Text(
                        anime.title, 
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
                      ),
                      subtitle: const Text("Anime", style: TextStyle(color: Colors.redAccent, fontSize: 12)),
                      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 16),
                      onTap: () {
                        // السطر 26 اللي كان فيه الخطأ دابا مصلح
                        Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (c) => DetailsScreen(anime: anime))
                        );
                      },
                    ),
                  );
                },
              );
            },
          ),
    );
  }
}
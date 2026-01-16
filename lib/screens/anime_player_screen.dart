import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class AnimePlayerScreen extends StatefulWidget {
  final String animeTitle;
  final int episodeNumber;
  final String animeId; // زدنا الـ ID هنا

  const AnimePlayerScreen({
    super.key, 
    required this.animeTitle, 
    required this.episodeNumber,
    required this.animeId,
  });

  @override
  State<AnimePlayerScreen> createState() => _AnimePlayerScreenState();
}

class _AnimePlayerScreenState extends State<AnimePlayerScreen> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    
    // تجربة سيرفر بديل كيدعم الأنمي بشكل أفضل
    // هاد الرابط كيحاول يفتح المشغل مباشرة
    String videoUrl = "https://vidsrc.me/embed/anime/${widget.animeId}/${widget.episodeNumber}";

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            // حماية من الإعلانات المنبثقة (Pop-ups)
            if (request.url.contains("vidsrc") || request.url.contains("google")) {
              return NavigationDecision.navigate;
            }
            return NavigationDecision.prevent; // كيبلوكي أي إعلان باغي يتفتح فصفحة جديدة
          },
        ),
      )
      ..loadRequest(Uri.parse(videoUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Episode ${widget.episodeNumber}"),
        backgroundColor: Colors.black,
      ),
      body: WebViewWidget(controller: controller),
    );
  }
}
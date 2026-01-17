import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class AnimePlayerScreen extends StatefulWidget {
  final String videoUrl;
  final String title;
  const AnimePlayerScreen({super.key, required this.videoUrl, required this.title});

  @override
  State<AnimePlayerScreen> createState() => _AnimePlayerScreenState();
}

class _AnimePlayerScreenState extends State<AnimePlayerScreen> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.videoUrl)); // كايفتح رابط فيسبوك المباشر
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: WebViewWidget(controller: controller),
    );
  }
}
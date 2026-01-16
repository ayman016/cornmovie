import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; //
import 'firebase_options.dart'; // الملف اللي كيصايبو FlutterFire CLI
import 'screens/home_screen.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

void main() async {
  // ضروري نأكدو على تهيئة الروابط مع السيستم قبل ما يبدا التطبيق
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Corn Movie - Anime Edition',
      debugShowCheckedModeBanner: false,
      
      // إعداد الثيم (Theme) باش يكون نقي ومناسب للأنمي (Dark Mode)
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: Colors.black, //
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.redAccent,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        // تعديل شكل الـ Card والـ ListTile
      ),
      
      // الصفحة اللي كيبدا منها التطبيق
      home: const HomeScreen(), //
    );
  }
}
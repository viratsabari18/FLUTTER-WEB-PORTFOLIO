import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyDLpeR4SMAT8nT4Z64d5yqQ1cbM-8Rppic',
      appId: '1:247896096742:web:792ab81494ae34faf72027',
      messagingSenderId: '247896096742',
      projectId: 'cilent-details',
      authDomain: 'cilent-details.firebaseapp.com',
      databaseURL: 'https://cilent-details-default-rtdb.asia-southeast1.firebasedatabase.app',
      storageBucket: 'cilent-details.firebasestorage.app',
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

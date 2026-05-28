import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_pertemuan_10/auth/auth_page.dart';
import 'firebase_options.dart'; // Berkas yang digenerate oleh FlutterFire CLI
import 'package:intl/date_symbol_data_file.dart';

void main() async {
  // Memastikan binding Flutter engine sudah siap sebelum inisialisasi
  WidgetsFlutterBinding.ensureInitialized();
  // Inisialisasi Firebase sesuai opsi platform saat ini
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Authentication',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: AuthPage(),
      debugShowCheckedModeBanner: false,
    ); // MaterialApp
  }
}
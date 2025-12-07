import 'package:flutter/material.dart';
import 'pages/file_upload_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Cleaning App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const FileUploadPage(),
    );
  }
}

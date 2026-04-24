import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/sorteio_provider.dart';
import 'pages/sorteio_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => SorteioProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sorteador',
      debugShowCheckedModeBanner: false,
      home: const SorteioPage(),
    );
  }
}
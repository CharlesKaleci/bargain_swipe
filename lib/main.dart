import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/market/presentation/market_screen.dart';

void main() {
  runApp(
    // Riverpod State yönetimi için tüm projeyi ProviderScope ile sarmalıyoruz
    const ProviderScope(
      child: BitPazariApp(),
    ),
  );
}

class BitPazariApp extends StatelessWidget {
  const BitPazariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bargain Swipe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Sahibinden açık teması
        useMaterial3: true,
      ),
      home: const MarketScreen(),
    );
  }
}
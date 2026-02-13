import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:google_fonts/google_fonts.dart';

import 'market_provider.dart';
import 'widgets/listing_card.dart';

class MarketScreen extends ConsumerWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(marketProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Sahibinden/Letgo tarzı açık gri arkaplan
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'BİT PAZARI',
          style: GoogleFonts.inter(
            color: Colors.black87,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
        actions: [
          // İleride buraya cüzdan bakiyemizi ekleyeceğiz
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text(
                '₺5,000',
                style: GoogleFonts.inter(
                  color: Colors.green.shade700,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: products.isEmpty
            ? Center(
                child: Text(
                  'Etrafta yeni ilan kalmadı.\nDaha sonra tekrar gel!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(color: Colors.grey.shade600, fontSize: 16),
                ),
              )
            : Column(
                children: [
                  const SizedBox(height: 20),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: CardSwiper(
                        cardsCount: products.length,
                        cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
                          return ListingCard(product: products[index]);
                        },
                        // Sadece Sol, Sağ ve Yukarı kaydırmaya izin veriyoruz (Aşağı kaydırma iptal)
                        allowedSwipeDirection: const AllowedSwipeDirection.only(
                          left: true,
                          right: true,
                          up: true,
                          down: false,
                        ),
                        onSwipe: (previousIndex, currentIndex, direction) {
                          final currentProduct = products[previousIndex];
                          
                          if (direction == CardSwiperDirection.right) {
                            // SAĞA KAYDIRMA: HEMEN AL
                            debugPrint('HEMEN ALINDI: ${currentProduct.title}');
                            // TODO: Cüzdandan parayı düş, eşyayı dükkan envanterine ekle
                          } 
                          else if (direction == CardSwiperDirection.left) {
                            // SOLA KAYDIRMA: PAS GEÇ
                            debugPrint('PAS GEÇİLDİ: ${currentProduct.title}');
                          } 
                          else if (direction == CardSwiperDirection.top) {
                            // YUKARI KAYDIRMA: PAZARLIK MASASI
                            debugPrint('PAZARLIĞA BAŞLANDI: ${currentProduct.title}');
                            // TODO: Pazarlık (Chat) ekranına yönlendir
                          }

                          // Kaydırma başarılı olduğunda true dönüyoruz ki kart ekrandan gitsin
                          return true; 
                        },
                      ),
                    ),
                  ),
                  
                  // Alt tarafa oyuncuya yönleri hatırlatan ipuçları ekleyelim
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildActionHint(Icons.close, 'PAS', Colors.grey.shade600),
                        _buildActionHint(Icons.handshake, 'PAZARLIK (↑)', Colors.blue.shade600),
                        _buildActionHint(Icons.shopping_cart, 'AL', Colors.green.shade600),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildActionHint(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.inter(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
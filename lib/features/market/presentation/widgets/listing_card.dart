import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../domain/product_model.dart';

class ListingCard extends StatelessWidget {
  final ProductModel product;

  const ListingCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- ÜST KISIM: BÜYÜK ÜRÜN FOTOĞRAFI ---
            Expanded(
              flex: 3, // Kartın %60'ı fotoğraf olacak
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: product.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) => const Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                  ),
                  // Fotoğraf üzerine ufak bir "Durum" etiketi
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        product.condition > 0.8 ? 'Sıfır Gibi' : product.condition > 0.5 ? 'İyi Durumda' : 'Yıpranmış',
                        style: GoogleFonts.inter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // --- ALT KISIM: İLAN BİLGİLERİ ---
            Expanded(
              flex: 2, // Kartın %40'ı bilgiler
              child: Padding(
                // YUKARIDAN-AŞAĞIDAN TAŞMAYI ÖNLEMEK İÇİN PADDING DÜŞÜRÜLDÜ
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Fiyat
                    Text(
                      '₺${product.askingPrice.toStringAsFixed(0)}',
                      style: GoogleFonts.inter(
                        color: const Color(0xFFE53935), 
                        fontSize: 24, // Ufak bir boyut optimizasyonu
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 4), // Boşluk daraltıldı
                    
                    // İlan Başlığı
                    Expanded(
                      child: AutoSizeText(
                        product.title,
                        style: GoogleFonts.inter(
                          color: Colors.black87,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        minFontSize: 12,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    
                    // Divider'ın dikey alanı 24'ten 12'ye düşürüldü
                    const Divider(height: 12, thickness: 1, color: Color(0xFFEEEEEE)),
                    
                    // Satıcı ve Konum
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 14, // 16'dan 14'e çekildi
                          backgroundColor: Colors.blue.shade50,
                          child: const Icon(Icons.person, size: 16, color: Colors.blue),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min, // Ekstra güvenlik: Sadece gerektiği kadar yer kapla
                            children: [
                              Text(
                                product.sellerName,
                                style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.location_on, size: 12, color: Colors.grey),
                                  const SizedBox(width: 2),
                                  Expanded(
                                    child: Text(
                                      product.location,
                                      style: GoogleFonts.inter(color: Colors.grey.shade600, fontSize: 11),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // Pazarlık Butonu İpucu
                        Container(
                          padding: const EdgeInsets.all(6), // 8'den 6'ya düşürüldü
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.handshake, color: Colors.green, size: 16), // 20'den 16'ya
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
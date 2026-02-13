import '../domain/product_model.dart';

class MockMarketRepository {
  List<ProductModel> getInitialListings() {
    return [
      ProductModel(
        id: '101',
        title: 'Kırmızı Tofaş Sol Dikiz Aynası (Orijinal)',
        askingPrice: 450.0,
        realValue: 200.0, // Aslında 200 eder, kazık yememek lazım!
        imageUrl: 'https://images.unsplash.com/photo-1542282088-fe8426682b8f?w=500&q=80', // Şimdilik araba detayı resmi
        sellerName: 'Tofaşcı_Hasan',
        location: 'Bağcılar, İstanbul',
        condition: 0.6,
      ),
      ProductModel(
        id: '102',
        title: 'Çizik ama Çalışan PS4 (Kolu yok)',
        askingPrice: 3500.0,
        realValue: 4500.0, // Fırsat ürünü! Ucuza kapatırsan dükkanda iyi kar bırakır.
        imageUrl: 'https://images.unsplash.com/photo-1606144042871-2a1f1faee31e?w=500&q=80', // Konsol resmi
        sellerName: 'Oyuncu_Genç_34',
        location: 'Kadıköy, İstanbul',
        condition: 0.4,
      ),
      ProductModel(
        id: '103',
        title: 'Antika Vazo (Ninemden kalma)',
        askingPrice: 15000.0,
        realValue: 500.0, // Tam bir dolandırıcı!
        imageUrl: 'https://images.unsplash.com/photo-1613946069412-38f7f1ff0b65?w=500&q=80', // Vazo resmi
        sellerName: 'Antikacı_Rıza',
        location: 'Çukurcuma, İstanbul',
        condition: 0.9,
      ),
    ];
  }
}
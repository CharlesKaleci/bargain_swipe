import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/product_model.dart';
import '../data/mock_market_repository.dart';

// İlan listesini yönetecek olan Provider
final marketProvider = NotifierProvider<MarketNotifier, List<ProductModel>>(() {
  return MarketNotifier();
});

class MarketNotifier extends Notifier<List<ProductModel>> {
  @override
  List<ProductModel> build() {
    // Uygulama açıldığında sahte ilanları yüklüyoruz
    return MockMarketRepository().getInitialListings();
  }

  // Kart kaydırıldığında (Sağa, Sola veya Yukarı) listeden o ürünü çıkaracağız
  void removeProduct(ProductModel product) {
    state = state.where((p) => p.id != product.id).toList();
  }
}
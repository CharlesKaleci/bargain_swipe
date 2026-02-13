class ProductModel {
  final String id;
  final String title;        // İlan Başlığı (Örn: "Az kullanılmış, dosta gider PS4")
  final double askingPrice;  // Satıcının istediği fiyat
  final double realValue;    // Eşyanın ASIL değeri (Bunu oyuncu bilmeyecek, dükkanda satarken kar/zarar için kullanacağız)
  final String imageUrl;     // Eşyanın fotoğrafı
  final String sellerName;   // Satıcı profili
  final String location;     // Konum (Örn: "Esenler, İstanbul")
  final double condition;    // Eşya durumu 0.0 ile 1.0 arası (1.0 = Sıfır gibi)

  ProductModel({
    required this.id,
    required this.title,
    required this.askingPrice,
    required this.realValue,
    required this.imageUrl,
    required this.sellerName,
    required this.location,
    required this.condition,
  });
}
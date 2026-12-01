import 'package:pas_flutter_33_samuel/models/makanan_model.dart';

/// Represents a food item and its selected quantity inside the shopping cart.
class CartItemModel {
  final MakananModel makanan;
  int quantity;

  CartItemModel({
    required this.makanan,
    required this.quantity,
  });

  double get hargaSatuan {
    final cleanPrice = makanan.hargaMakanan.replaceAll('.', '').trim();
    return double.tryParse(cleanPrice) ?? 0.0;
  }

  double get itemTotal => hargaSatuan * quantity;
}

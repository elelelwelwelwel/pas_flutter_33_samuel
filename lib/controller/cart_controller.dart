import 'package:get/get.dart';
import 'package:pas_flutter_33_samuel/models/cart_item_model.dart';
import 'package:pas_flutter_33_samuel/models/makanan_model.dart';

/// Manages the shopping cart items and automatic payment calculations (Subtotal, Diskon, PPN 5%, Total Bayar).
class CartController extends GetxController {
  final RxList<CartItemModel> cartItems = <CartItemModel>[].obs;

  int get totalItemCount =>
      cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      cartItems.fold(0.0, (sum, item) => sum + item.itemTotal);

  /// Automatic discount: <500.000 = 3%, 500.000-1.000.000 = 4%, >1.000.000 = 5%.
  double get diskonPersen {
    if (subtotal <= 0) return 0.0;
    if (subtotal < 500000) return 3.0;
    if (subtotal <= 1000000) return 4.0;
    return 5.0;
  }

  double get nominalDiskon => subtotal * (diskonPersen / 100);

  double get subtotalSetelahDiskon => subtotal - nominalDiskon;

  double get ppn => subtotalSetelahDiskon * 0.05;

  double get totalBayar => subtotalSetelahDiskon + ppn;

  /// Adds [qty] of [makanan] to the cart, accumulating if the item already exists.
  void addToCart(MakananModel makanan, int qty) {
    if (qty <= 0) return;

    final existingIndex = cartItems.indexWhere(
      (item) => item.makanan.namaMakanan == makanan.namaMakanan,
    );

    if (existingIndex != -1) {
      cartItems[existingIndex].quantity += qty;
      cartItems.refresh();
    } else {
      cartItems.add(CartItemModel(makanan: makanan, quantity: qty));
    }
  }

  void incrementQty(int index) {
    if (index < 0 || index >= cartItems.length) return;
    cartItems[index].quantity++;
    cartItems.refresh();
  }

  void decrementQty(int index) {
    if (index < 0 || index >= cartItems.length) return;
    if (cartItems[index].quantity > 1) {
      cartItems[index].quantity--;
      cartItems.refresh();
    } else {
      cartItems.removeAt(index);
    }
  }

  void removeItem(int index) {
    if (index < 0 || index >= cartItems.length) return;
    cartItems.removeAt(index);
  }

  void clearCart() {
    cartItems.clear();
  }

  /// Formats a numeric amount into Indonesian Rupiah display format (e.g. Rp 25.000).
  static String formatRupiah(double value) {
    final intVal = value.round().toString();
    final buffer = StringBuffer();
    for (int i = 0; i < intVal.length; i++) {
      final posFromEnd = intVal.length - i;
      buffer.write(intVal[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp $buffer';
  }
}

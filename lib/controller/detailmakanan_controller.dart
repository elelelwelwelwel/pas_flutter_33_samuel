import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter_33_samuel/controller/cart_controller.dart';
import 'package:pas_flutter_33_samuel/models/makanan_model.dart';

class DetailMakananController extends GetxController {
  late MakananModel makanan;
  final TextEditingController qtyController = TextEditingController(text: '1');

  var hargaSatuan = 0.0.obs;
  var pilihanMakanan = ''.obs;
  var quantity = 1.obs;

  @override
  void onInit() {
    super.onInit();
    makanan = Get.arguments;
    pilihanMakanan.value = makanan.namaMakanan;

    final String cleanPrice = makanan.hargaMakanan.replaceAll('.', '').trim();
    hargaSatuan.value = double.tryParse(cleanPrice) ?? 0.0;
  }

  void incrementQty() {
    final current = int.tryParse(qtyController.text.trim()) ?? 0;
    final next = current + 1;
    quantity.value = next;
    qtyController.text = next.toString();
  }

  void decrementQty() {
    final current = int.tryParse(qtyController.text.trim()) ?? 1;
    if (current > 1) {
      final next = current - 1;
      quantity.value = next;
      qtyController.text = next.toString();
    }
  }

  void onQtyChanged(String value) {
    final parsed = int.tryParse(value.trim());
    if (parsed != null && parsed > 0) {
      quantity.value = parsed;
    } else {
      quantity.value = 0;
    }
  }

  void addToCart() {
    final qty = int.tryParse(qtyController.text.trim()) ?? 0;
    if (qty <= 0) {
      Get.snackbar(
        'Jumlah tidak valid',
        'Masukkan jumlah makanan minimal 1',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final cartController = Get.isRegistered<CartController>()
        ? Get.find<CartController>()
        : Get.put(CartController());

    cartController.addToCart(makanan, qty);
    Get.back();
    Get.snackbar(
      'Ditambahkan ke Keranjang',
      '${qty}x ${makanan.namaMakanan} masuk ke keranjang',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void onClose() {
    qtyController.dispose();
    super.onClose();
  }
}

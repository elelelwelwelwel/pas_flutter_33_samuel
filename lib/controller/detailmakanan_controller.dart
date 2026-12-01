import 'package:get/get.dart';
import 'package:pas_flutter_33_samuel/models/makanan_model.dart';

class DetailMakananController extends GetxController {
  late MakananModel makanan;

  var pilihanMakanan = ''.obs;
  var hargaMakanan = 0.0.obs;

  var quantity = 0.obs;
  var subtotal = 0.0.obs;
  var banyakPPN = 0.0.obs;
  var grandTotal = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    makanan = Get.arguments;
    pilihanMakanan.value = makanan.namaMakanan;
    String cleanPrice = makanan.hargaMakanan.replaceAll('.', '').replaceAll(',', '');
    hargaMakanan.value = double.parse(cleanPrice);
  }

  void selectTicket(double price) {
    hargaMakanan.value = price;
  }

  void calculateTicket(int qty, double value) {
    quantity.value = qty;

    subtotal.value = hargaMakanan.value * qty;

    banyakPPN.value = subtotal.value * 0.11;

    grandTotal.value = subtotal.value + banyakPPN.value;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter_33_samuel/controller/detailmakanan_controller.dart';

class DetailMakananPage extends StatelessWidget {
  DetailMakananPage({super.key});

  final controller = Get.put(DetailMakananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(controller.makanan.namaMakanan)),
      body: Container(
        margin: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                controller.makanan.gambarMakanan,
                width: 200,
                height: 200,
              ),
            ),
            SizedBox(height: 20),
            Text(
              controller.makanan.namaMakanan,
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 8),
            Text(
              "Rp ${controller.makanan.hargaMakanan}",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 16),
            Text("Deskripsi:", style: TextStyle(fontSize: 16)),
            Text(
              controller.makanan.deskripsiMakanan,
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 16),
            TextField(
              controller: controller.qtyController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah Makanan',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                controller.addToCart();
              },
              child: const Text('Tambah ke Keranjang'),
            ),
          ],
        ),
      ),
    );
  }
}

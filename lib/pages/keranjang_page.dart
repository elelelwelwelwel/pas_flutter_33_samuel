import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter_33_samuel/controller/cart_controller.dart';

class KeranjangPage extends StatelessWidget {
  KeranjangPage({super.key});

  final CartController cartController = Get.isRegistered<CartController>()
      ? Get.find<CartController>()
      : Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return const Center(
            child: Text('Keranjang masih kosong'),
          );
        }

        return Container(
          margin: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cartController.cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartController.cartItems[index];
                    return Dismissible(
                      key: ValueKey(item.makanan.namaMakanan),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (direction) {
                        cartController.removeItem(index);
                      },
                      child: Card(
                        child: ListTile(
                          leading: Image.network(
                            item.makanan.gambarMakanan,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(item.makanan.namaMakanan),
                          subtitle: Text(
                            'Rp ${item.makanan.hargaMakanan} x ${item.quantity} = Rp ${item.itemTotal.toStringAsFixed(0)}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () =>
                                    cartController.decrementQty(index),
                                icon: const Icon(Icons.remove),
                              ),
                              Text('${item.quantity}'),
                              IconButton(
                                onPressed: () =>
                                    cartController.incrementQty(index),
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              const Divider(),
              const Text(
                'Rincian Pembayaran:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Subtotal: Rp ${cartController.subtotal.toStringAsFixed(0)}',
              ),
              Text(
                'Diskon (${cartController.diskonPersen.toStringAsFixed(0)}%): Rp ${cartController.nominalDiskon.toStringAsFixed(0)}',
              ),
              Text(
                'PPN (5%): Rp ${cartController.ppn.toStringAsFixed(0)}',
              ),
              const Divider(),
              Text(
                'Total Bayar: Rp ${cartController.totalBayar.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Total Pembayaran'),
                      content: Text(
                        'Total Bayar: Rp ${cartController.totalBayar.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      actions: [
                        ElevatedButton(
                          onPressed: () {
                            cartController.clearCart();
                            Get.back();
                            Get.back();
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text('Bayar'),
              ),
            ],
          ),
        );
      }),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter_33_samuel/controller/feat_page_controller.dart';

class FeatPage extends StatelessWidget {
  FeatPage({super.key});

  final controller = Get.put(FeatPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        // 4. Tampilkan CircularProgressIndicator saat proses ambil data berlangsung
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final teamsList = controller.listModel.value?.teams;

        if (teamsList == null || teamsList.isEmpty) {
          return const Center(
            child: Text("Data tim tidak ditemukan"),
          );
        }

        // Tampilkan daftar tim sepak bola English Premier League menggunakan ListView.builder
        return ListView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: teamsList.length,
          itemBuilder: (context, index) {
            final team = teamsList[index];

            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                child: ListTile(
                  // 3a. Logo Klub (strBadge)
                  leading: SizedBox(
                    width: 55,
                    height: 55,
                    child: Image.network(
                      team.strBadge,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.sports_soccer, size: 40, color: Colors.grey),
                    ),
                  ),
                  // 3b. Nama Klub (strTeam)
                  title: Text(
                    team.strTeam,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // 3c. Nama Stadion (strStadium)
                  subtitle: Row(
                    children: [
                      const Icon(Icons.stadium_outlined, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          team.strStadium.isNotEmpty ? team.strStadium : "-",
                          style: const TextStyle(fontSize: 13, color: Colors.black87),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
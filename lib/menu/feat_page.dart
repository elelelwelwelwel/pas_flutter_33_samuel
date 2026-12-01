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

        return ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: teamsList.length,
          itemBuilder: (context, index) {
            final team = teamsList[index];

            return Card(
              elevation: 5,
              margin: const EdgeInsets.all(6),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: ListTile(
                  leading: SizedBox(
                    width: 105,
                    height: 105,
                    child: Image.network(
                      team.strBadge,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.sports_soccer, size: 40, color: Colors.grey),
                    ),
                  ),
                  title: Text(
                    team.strTeam,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "Stadion: ${team.strStadium.isNotEmpty ? team.strStadium : '-'}",
                    style: const TextStyle(fontSize: 13, color: Colors.black87),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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

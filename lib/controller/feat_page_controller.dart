import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_flutter_33_samuel/models/team_model.dart';

class FeatPageController extends GetxController {
  var isLoading = true.obs;
  var listModel = Rxn<PremierLeagueModel>();

  @override
  void onInit() {
    super.onInit();
    loadTeams();
  }

  void loadTeams() async {
    try {
      isLoading.value = true;
      // 1. Endpoint URL resmi sesuai ketentuan soal
      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
      );

      // 2. Method GET
      final response = await http.get(url);

      if (response.statusCode == 200) {
        listModel.value = premierLeagueModelFromJson(response.body);
      } else {
        Get.snackbar("Error", "Gagal mengambil data dari server");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
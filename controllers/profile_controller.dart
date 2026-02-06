import 'package:get/get.dart';
import '../models/profile_model.dart';
import '../services/profile_service.dart';

class ProfileController extends GetxController {
  var isLoading = true.obs;
  var profile = Rxn<ProfileModel>();

  final ProfileService _service = ProfileService();

  @override
  void onInit() {
    fetchProfile();
    super.onInit();
  }

  fetchProfile() async {
    isLoading(true);
    try {
      profile.value = await _service.fetchProfile();
    } finally {
      isLoading(false);
    }
  }
}

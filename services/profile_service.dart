import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import '../models/profile_model.dart';

class ProfileService {
  final box = GetStorage();

  Future<ProfileModel?> fetchProfile() async {
    final token = box.read("token") ?? "";

    try {
      final response = await http.get(
        Uri.parse("https://dummyjson.com/auth/me"),
        headers: {
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        return ProfileModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("Failed to load profile");
      }
    } catch (e) {
      print("❌ Profile Error: $e");
      return null;
    }
  }
}
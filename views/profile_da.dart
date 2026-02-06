import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class Prof extends StatelessWidget {
  const Prof({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      appBar: AppBar(title: const Text("Profile Page")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.profile.value == null) {
          return const Center(child: Text("No profile data found"));
        }

        final user = controller.profile.value!;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(user.image),
                ),
              ),
              SizedBox(height: 20),
              info("ID", user.id),
              info("Name", "${user.firstName} ${user.lastName}"),
              info("Maiden Name", user.maidenName),
              info("Age", user.age),
              info("Gender", user.gender),
              info("Email", user.email),
              info("Phone", user.phone),
              info("Username", user.username),
              info("Birth Date", user.birthDate),
              info("Blood Group", user.bloodGroup),
              info("Height", user.height),
              info("Weight", user.weight),
              info("Eye Color", user.eyeColor),
              info("Hair", "${user.hairColor} - ${user.hairType}"),
              info("Address", "${user.address}, ${user.city}, ${user.country}"),
              info("University", user.university),
              info("Company", user.companyName),
              info("Department", user.companyDepartment),
              info("Job Title", user.companyTitle),
              info("Role", user.role),
            ],
          ),
        );
      }),
    );
  }

  Widget info(String key, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        "$key : $value",
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}

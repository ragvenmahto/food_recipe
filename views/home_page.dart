import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled1/GetX_Just_Profile/views/profile_da.dart';
import 'package:untitled1/GetX_Just_Profile/views/recipe_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home 1")),

      // ---------------- DRAWER ----------------
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "App Menu",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            // Home Tile
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context); // Close Drawer
                // You're already on Home, so no navigation needed
              },
            ),

            // Profile Tile
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {
                Navigator.pop(context); // Close drawer first
                Get.to(() => const Prof()); // Navigate to Profile
              },
            ),

            ListTile(
              leading: const Icon(Icons.food_bank),
              title: const Text("Recipe"),
              onTap: () {
                Navigator.pop(context); // Close drawer first
                Get.to(() => const RecipePage()); // Navigate to Profile
              },
            ),

          ],
        ),
      ),

      // ---------------- BODY ----------------
      body: const Center(
        child: Text(
          "Welcome to Home Page",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

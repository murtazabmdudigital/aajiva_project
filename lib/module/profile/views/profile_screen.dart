import 'package:aajiva_project/module/profile/views/logout_profile.dart';
import 'package:aajiva_project/module/wishlist/views/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class LogoutProfileScreen extends StatefulWidget {
  const LogoutProfileScreen({super.key});

  @override
  State<LogoutProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<LogoutProfileScreen> {
  // 🔥 NEW: Logout dialog function
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                Navigator.pop(context); // close dialog

                // 👉 Add your logout logic here
                print("User Logged Out");
              },
              child: const Text("Logout"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDD0D0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEDD0D0),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFFFAF0F0),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),

              Stack(
                children: [
                  // Profile image
                  CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage("assets/images/imagee.png"),
                  ),

                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        // handle image pick
                      },
                      child: Container(
                        height: 28,
                        width: 28,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProfileScreen(),
                              ),
                            );
                          },
                          child: const Icon(
                            Icons.edit,
                            size: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const Text(
                "Disha Sharma",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                "+91xxxxx xxxxx",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              const SizedBox(height: 30),

              _buildSectionTitle("My Orders"),
              const SizedBox(height: 8),
              _buildMenuCard([
                _buildMenuItem(
                  Icons.crop_square_outlined,
                  "Track order",
                  () {},
                ),
                _buildDivider(),
                _buildMenuItem(Icons.location_on_outlined, "My Orders", () {}),
              ]),

              const SizedBox(height: 24),

              _buildSectionTitle("My Activity"),
              const SizedBox(height: 8),
              _buildMenuCard([
                _buildMenuItem(Icons.share_outlined, "Shared Product", () {}),
                _buildDivider(),
                _buildMenuItem(Icons.favorite_border, "Wishlist", () {
                Get.toNamed('/wishlist');
                }),

                _buildDivider(),
                _buildMenuItem(
                  Icons.access_time_outlined,
                  "Order History",
                  () {},
                ),
                _buildDivider(),
                _buildMenuItem(
                  Icons.language_outlined,
                  "Change Language",
                  () {},
                ),
              ]),

              const SizedBox(height: 24),

              _buildSectionTitle("Others"),
              const SizedBox(height: 8),
              _buildMenuCard([
                _buildMenuItem(Icons.phone_outlined, "Help & Support", () {}),
                _buildDivider(),
                _buildMenuItem(Icons.shield_outlined, "Privacy Police", () {}),
                _buildDivider(),
                _buildMenuItem(
                  Icons.description_outlined,
                  "Terms & Conditions",
                  () {},
                ),
                _buildDivider(),
                _buildMenuItem(Icons.settings_outlined, "Settings", () {}),
                _buildDivider(),

                // 🔥 UPDATED: Logout click
                _buildMenuItem(Icons.logout, "Logout", () {
                  _showLogoutDialog(); // 👈 call dialog
                }),
              ]),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(children: children),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 22, color: Colors.black87),
            const SizedBox(width: 16),
            Text(
              label,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.grey.shade100,
      indent: 16,
      endIndent: 16,
    );
  }
}

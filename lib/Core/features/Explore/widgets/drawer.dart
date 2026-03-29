import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xffF5F6FA),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              Row(
                children: const [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage("https://i.pravatar.cc/150"),
                  ),
                  SizedBox(width: 12),
                  Text(
                    "Ashfak Sayem",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              _drawerItem(Icons.person_outline, "My Profile"),
              _drawerItem(Icons.chat_bubble_outline, "Massage", badge: "3"),
              _drawerItem(Icons.calendar_today_outlined, "Calender"),
              _drawerItem(Icons.bookmark_border, "Bookmark"),
              _drawerItem(Icons.mail_outline, "Contact Us"),
              _drawerItem(Icons.settings_outlined, "Settings"),
              _drawerItem(Icons.help_outline, "Helps & FAQs"),

              const Spacer(),

              _drawerItem(Icons.logout, "Sign Out"),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: const Color(0xff00C6AE).withOpacity(.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.workspace_premium, color: Color(0xff00C6AE)),
                    SizedBox(width: 8),
                    Text(
                      "Upgrade Pro",
                      style: TextStyle(
                        color: Color(0xff00C6AE),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, {String? badge}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[700]),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 15, color: Colors.black),
            ),
          ),
          if (badge != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                badge,
                style: const TextStyle(color: Colors.black, fontSize: 10),
              ),
            ),
        ],
      ),
    );
  }
}

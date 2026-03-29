import 'package:bookapp/Core/features/Profile/profileedit.dart';
import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text("Profile", style: TextStyle(color: Colors.black)),
        centerTitle: false,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 10),

            /// 👤 Avatar
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage("https://i.pravatar.cc/300"),
            ),

            const SizedBox(height: 12),

            /// 👤 Name
            const Text(
              "Ashfak Sayem",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 20),

            /// 👥 Followers / Following
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _statItem("350", "Following"),
                Container(
                  height: 35,
                  width: 1,
                  color: Colors.grey.shade300,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                ),
                _statItem("346", "Followers"),
              ],
            ),

            const SizedBox(height: 20),

            /// ✏️ Edit Profile Button
            OutlinedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UserProfileEdit()),
                );
              },
              icon: const Icon(Icons.edit_outlined),
              label: const Text("Edit Profile"),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                side: const BorderSide(color: Color(0xff5669FF)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// 📝 About Me
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "About Me",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),

            const SizedBox(height: 10),

            RichText(
              text: const TextSpan(
                style: TextStyle(color: Colors.grey, height: 1.6),
                children: [
                  TextSpan(
                    text:
                        "Enjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchase. ",
                  ),
                  TextSpan(
                    text: "Read More",
                    style: TextStyle(
                      color: Color(0xff5669FF),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Interest",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xff5669FF).withOpacity(.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.edit, size: 14, color: Color(0xff5669FF)),
                      SizedBox(width: 4),
                      Text(
                        "CHANGE",
                        style: TextStyle(
                          color: Color(0xff5669FF),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// 🎨 Interests Chips
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                InterestChip("Games Online", Color(0xff6A7FDB)),
                InterestChip("Concert", Color(0xffFF5A5F)),
                InterestChip("Music", Color(0xffFF8C42)),
                InterestChip("Art", Color(0xff8E67F1)),
                InterestChip("Movie", Color(0xff2ECC71)),
                InterestChip("Others", Color(0xff3AB0C9)),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  static Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

class InterestChip extends StatelessWidget {
  final String text;
  final Color color;

  const InterestChip(this.text, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(color: Colors.white)),
    );
  }
}

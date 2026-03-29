import 'package:bookapp/Core/features/Explore/widgets/invitsheet.dart';
import 'package:flutter/material.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F7),

      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Image.asset(
                      "assets/images/image 84.png",
                      height: 260,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    /// تدرج لتوضيح النص
                    Container(
                      height: 260,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(.4),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      top: 50,
                      left: 16,
                      child: _circleIcon(
                        Icons.arrow_back,
                        () => Navigator.pop(context),
                      ),
                    ),

                    Positioned(
                      top: 50,
                      right: 16,
                      child: _circleIcon(Icons.bookmark_border, () {}),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 15,
                          color: Colors.black.withOpacity(.08),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        _avatars(),
                        const SizedBox(width: 10),
                        const Text(
                          "+20 Going",
                          style: TextStyle(
                            color: Color(0xff5669FF),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        ElevatedButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (_) => const InviteFriendsSheet(),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff5669FF),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text(
                            "Invite",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                /// 🔹 العنوان
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "International Band\nMusic Concert",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                      color: Colors.black,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                /// 🔹 التاريخ
                _infoTile(
                  icon: Icons.calendar_month,
                  title: "14 December, 2021",

                  subtitle: "Tuesday, 4:00PM - 9:00PM",
                ),

                /// 🔹 الموقع
                _infoTile(
                  icon: Icons.location_on,
                  title: "Gala Convention Center",
                  subtitle: "36 Guild Street London, UK",
                ),

                /// 🔹 المنظم
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 22,
                        backgroundImage: AssetImage("assets/images/p1.jpg"),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ashfak Sayem",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            "Organizer",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      const Spacer(),
                      TextButton(onPressed: () {}, child: const Text("Follow")),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                /// 🔹 About Event
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "About Event",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "Enjoy your favorite dishe and a lovely your friends "
                    "and family and have a great time. Food from local food "
                    "trucks will be available for purchase. Read More...",
                    style: TextStyle(color: Colors.grey, height: 1.5),
                  ),
                ),

                const SizedBox(height: 120),
              ],
            ),
          ),

          /// 🔹 زر شراء التذاكر ثابت بالأسفل
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 18),
                backgroundColor: const Color(0xff5669FF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Text(
                "BUY TICKET \$120",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 أيقونة دائرية أعلى الصورة
  Widget _circleIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.9),
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(8),
        child: Icon(icon),
      ),
    );
  }

  /// 🔹 معلومات التاريخ والموقع
  Widget _infoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xffEEF0FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xff5669FF)),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 3),
              Text(subtitle, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  /// 🔹 صور المشاركين
  Widget _avatars() {
    return SizedBox(
      width: 70,
      height: 30,
      child: Stack(
        children: const [
          Positioned(
            left: 0,
            child: CircleAvatar(
              radius: 14,
              backgroundImage: AssetImage("assets/images/p1.jpg"),
            ),
          ),
          Positioned(
            left: 20,
            child: CircleAvatar(
              radius: 14,
              backgroundImage: AssetImage("assets/images/p2.jpg"),
            ),
          ),
          Positioned(
            left: 40,
            child: CircleAvatar(
              radius: 14,
              backgroundImage: AssetImage("assets/images/p3.jpg"),
            ),
          ),
        ],
      ),
    );
  }
}

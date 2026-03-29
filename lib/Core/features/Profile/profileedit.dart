import 'package:flutter/material.dart';

class UserProfileEdit extends StatefulWidget {
  const UserProfileEdit({super.key});

  @override
  State<UserProfileEdit> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileEdit>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        actions: const [
          Icon(Icons.more_vert, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),

      body: Column(
        children: [
          /// 👤 صورة المستخدم
          const SizedBox(height: 10),
          const CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage("https://i.pravatar.cc/300"),
          ),

          const SizedBox(height: 12),

          /// 👤 الاسم
          const Text(
            "David Silbia",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 18),

          /// 👥 المتابعين
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _statItem("350", "Following"),
              Container(
                height: 30,
                width: 1,
                color: Colors.grey.shade300,
                margin: const EdgeInsets.symmetric(horizontal: 20),
              ),
              _statItem("346", "Followers"),
            ],
          ),

          const SizedBox(height: 20),

          /// 🔘 الأزرار
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xff5C6CF2), Color(0xff5669FF)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person_add_alt_1, color: Colors.white),
                          SizedBox(width: 6),
                          Text("Follow", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xff5669FF)),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.chat_bubble_outline,
                            color: Color(0xff5669FF),
                          ),
                          SizedBox(width: 6),
                          Text(
                            "Messages",
                            style: TextStyle(color: Color(0xff5669FF)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          /// 🔹 Tabs
          TabBar(
            controller: tabController,
            indicatorColor: const Color(0xff5669FF),
            labelColor: const Color(0xff5669FF),
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(text: "ABOUT"),
              Tab(text: "EVENT"),
              Tab(text: "REVIEWS"),
            ],
          ),

          /// 🔹 محتوى التبويبات
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                _aboutTab(),
                const Center(child: Text("No Events")),
                const Center(child: Text("No Reviews")),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _aboutTab() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: RichText(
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
    );
  }

  static Widget _statItem(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

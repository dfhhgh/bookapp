import 'package:bookapp/Core/features/Explore/widgets/notifitem.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          "Notification",
          style: TextStyle(color: Colors.black),
        ),
        actions: const [
          Icon(Icons.more_vert, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        children: const [
          NotificationItem(
            name: "David Silbia",
            message: "Invite Jo Malone London’s Mother’s",
            time: "Just now",
            showActions: true,
          ),

          NotificationItem(
            name: "Adnan Safi",
            message: "Started following you",
            time: "5 min ago",
          ),

          NotificationItem(
            name: "Joan Baker",
            message: "Invite A virtual Evening of Smooth Jazz",
            time: "20 min ago",
            showActions: true,
          ),

          NotificationItem(
            name: "Ronald C. Kinch",
            message: "Like you events",
            time: "1 hr ago",
          ),

          NotificationItem(
            name: "Clara Tolson",
            message: "Join your Event Gala Music Festival",
            time: "9 hr ago",
          ),

          NotificationItem(
            name: "Jennifer Fritz",
            message: "Invite you International Kids Safe",
            time: "Tue, 5:10 pm",
            showActions: true,
          ),

          NotificationItem(
            name: "Eric G. Prickett",
            message: "Started following you",
            time: "Wed, 3:30 pm",
          ),
        ],
      ),
    );
  }
}

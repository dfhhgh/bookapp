import 'dart:ui';

import 'package:flutter/material.dart';

class NotificationItem extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final bool showActions;

  const NotificationItem({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    this.showActions = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 👤 صورة
          const CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage("https://i.pravatar.cc/150"),
          ),

          const SizedBox(width: 12),

          /// النصوص
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      height: 1.4,
                    ),
                    children: [
                      TextSpan(
                        text: "$name ",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: message),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                if (showActions)
                  Row(
                    children: [
                      _actionButton("Reject", false),
                      const SizedBox(width: 10),
                      _actionButton("Accept", true),
                    ],
                  ),
              ],
            ),
          ),

          /// الوقت
          Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _actionButton(String text, bool primary) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: primary ? const Color(0xff5669FF) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: primary ? Colors.transparent : Colors.grey.shade300,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: primary ? Colors.white : Colors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../widgets/evencard.dart';

class UpcomingEvents extends StatelessWidget {
  const UpcomingEvents();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          Row(
            children: const [
              Text(
                "Upcoming Events",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Spacer(),
              Text("See All", style: TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 15),

          SizedBox(
            height: 210,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                EventCard(urlimage: "assets/images/image 84.png"),
                EventCard(urlimage: "assets/images/image 84.png"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

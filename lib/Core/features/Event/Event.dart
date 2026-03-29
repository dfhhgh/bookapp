import 'package:bookapp/Core/features/Event/exploreevent.dart';
import 'package:bookapp/Core/features/auth/widgets/Submitbutton.dart';
import 'package:flutter/material.dart';

class Event extends StatefulWidget {
  const Event({super.key});

  @override
  State<Event> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<Event> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F7),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text("Events", style: TextStyle(color: Colors.black)),
        centerTitle: false,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
      ),

      body: Column(
        children: [
          /// 🔹 Tabs
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                _tabButton("UPCOMING", 0),
                _tabButton("PAST EVENTS", 1),
              ],
            ),
          ),

          const Spacer(),

          /// 🔹 Illustration
          Image.asset("assets/images/upcom.png", height: 170),

          const SizedBox(height: 20),

          const Text(
            "No Upcoming Event",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Lorem ipsum dolor sit amet,\nconsectetur",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),

          const Spacer(),

          submitbutton(
            w: MediaQuery.of(context).size.width,
            h: MediaQuery.of(context).size.height,
            txt: 'Explore Events ',
            event: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return EventsScreen();
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _tabButton(String text, int index) {
    bool selected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: selected ? const Color(0xff5669FF) : Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

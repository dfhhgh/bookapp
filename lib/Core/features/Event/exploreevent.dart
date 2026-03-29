import 'package:bookapp/Core/features/Explore/widgets/evencard.dart';
import 'package:flutter/material.dart';

class EventsScreen extends StatelessWidget {
  EventsScreen({super.key});
  List<Listeventcard> evlist = [
    Listeventcard(url: "assets/icons/1.png"),
    Listeventcard(url: "assets/icons/2.png"),
    Listeventcard(url: "assets/icons/3.png"),
    Listeventcard(url: "assets/icons/4.png"),
    Listeventcard(url: "assets/icons/6.png"),
    Listeventcard(url: "assets/icons/2.png"),
    Listeventcard(url: "assets/icons/3.png"),
    Listeventcard(url: "assets/icons/4.png"),
    Listeventcard(url: "assets/icons/6.png"),
    Listeventcard(url: "assets/icons/2.png"),
    Listeventcard(url: "assets/icons/3.png"),
    Listeventcard(url: "assets/icons/4.png"),
    Listeventcard(url: "assets/icons/6.png"),
    Listeventcard(url: "assets/icons/2.png"),
    Listeventcard(url: "assets/icons/3.png"),
    Listeventcard(url: "assets/icons/4.png"),
    Listeventcard(url: "assets/icons/6.png"),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xffF5F5F7),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text("Events", style: TextStyle(color: Colors.black)),
        actions: const [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 12),
          Icon(Icons.more_vert, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: evlist.length,
        itemBuilder: (BuildContext context, int index) {
          return evlist[index];
        },
      ),
    );
  }
}

class Listeventcard extends StatelessWidget {
  const Listeventcard({super.key, required this.url});
  final String url;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text("Jo Malone London’s Mother’s Day Presents"),
      leading: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(url), fit: BoxFit.fill),
        ),
      ),
      subtitle: Row(
        children: [
          Icon(Icons.location_on),
          Text("Radius Gallery • Santa Cruz, CA"),
        ],
      ),
    );
  }
}

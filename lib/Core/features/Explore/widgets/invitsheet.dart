import 'package:bookapp/Core/features/auth/widgets/Submitbutton.dart';
import 'package:flutter/material.dart';

class InviteFriendsSheet extends StatefulWidget {
  const InviteFriendsSheet({super.key});

  @override
  State<InviteFriendsSheet> createState() => _InviteFriendsSheetState();
}

class _InviteFriendsSheetState extends State<InviteFriendsSheet> {
  List<bool> selected = List.generate(10, (_) => false);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        children: [
          /// 🔹 المقبض العلوي
          Container(
            width: 40,
            height: 5,
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          /// 🔹 العنوان
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Invite Friend",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 15),

          /// 🔹 حقل البحث
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            height: 45,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: const Row(
              children: [
                Expanded(
                  child: Text("Search", style: TextStyle(color: Colors.grey)),
                ),
                Icon(Icons.search, color: Color(0xff5669FF)),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: selected.length,
              itemBuilder: (context, index) {
                return _friendItem(index);
              },
            ),
          ),

          submitbutton(
            w: MediaQuery.of(context).size.width,
            h: MediaQuery.of(context).size.width,
            txt: "Invite",
          ),
        ],
      ),
    );
  }

  Widget _friendItem(int index) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 6),
      leading: CircleAvatar(radius: 22, backgroundColor: Colors.grey.shade300),
      title: Text(
        "Friend Name",
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: const Text("300 Followers"),
      trailing: GestureDetector(
        onTap: () {
          setState(() {
            selected[index] = !selected[index];
          });
        },
        child: CircleAvatar(
          radius: 12,
          backgroundColor: selected[index]
              ? const Color(0xff5669FF)
              : Colors.grey.shade300,
          child: selected[index]
              ? const Icon(Icons.check, size: 16, color: Colors.white)
              : null,
        ),
      ),
    );
  }
}

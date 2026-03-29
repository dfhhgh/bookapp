import 'package:flutter/material.dart';

class InviteCard extends StatelessWidget {
  const InviteCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xffD8F3F1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/77mLIhf8TW 1.png"),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Invite your friends",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text("Get \$20 for ticket"),
                    SizedBox(height: 10),
                    ElevatedButton(onPressed: null, child: Text("INVITE")),
                  ],
                ),
              ),
            ),

            Image.asset(
              "assets/images/77mLIhf8TW 1.png",
              width: 25,
              height: 25,
            ),
          ],
        ),
      ),
    );
  }
}

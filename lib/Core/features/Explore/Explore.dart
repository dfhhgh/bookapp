import 'package:bookapp/Core/features/Explore/widgets/category.dart';
import 'package:bookapp/Core/features/Explore/widgets/drawer.dart';
import 'package:bookapp/Core/features/Explore/widgets/headr%5Der.dart';
import 'package:bookapp/Core/features/Explore/widgets/invitecard.dart';
import 'package:bookapp/Core/features/Explore/widgets/upevencts.dart';
import 'package:flutter/material.dart';

class Explore extends StatelessWidget {
  const Explore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                alignment: AlignmentGeometry.bottomCenter,
                children: [HeaderSection(), CategorySection()],
              ),
              const SizedBox(height: 20),
              const UpcomingEvents(),
              const SizedBox(height: 20),
              const InviteCard(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

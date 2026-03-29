import 'package:bookapp/Core/features/Event/Event.dart';
import 'package:bookapp/Core/features/Explore/Explore.dart';
import 'package:bookapp/Core/features/Home/widgets/customnave.dart';
import 'package:bookapp/Core/features/Map/Map.dart';
import 'package:bookapp/Core/features/Profile/Profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Home extends StatefulWidget {
  static final String routname = "Home";
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;

  final PageController pageController = PageController();

  final List<Widget> pages = [Explore(), Event(), Mappage(), Profile()];

  void onTabTapped(int index) {
    setState(() => currentIndex = index);
    pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: pages,
      ),

      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTabTapped: onTabTapped,
      ),
    );
  }
}

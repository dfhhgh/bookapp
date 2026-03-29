import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTabTapped;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTabTapped,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double width = constraints.maxWidth;

        // 🔹 قيم ديناميكية حسب حجم الشاشة
        double navHeight = width * 0.18;
        double circleSize = width * 0.16;
        double iconSize = width * 0.065;
        double gap = circleSize;

        return SizedBox(
          height: navHeight,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              /// الشريط السفلي
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: navHeight * 0.7,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 20,
                        color: Colors.black.withOpacity(0.1),
                      ),
                    ],
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      navItem(Icons.explore, 0, "Explore", iconSize),
                      navItem(Icons.event, 1, "Events", iconSize),
                      SizedBox(width: gap),
                      navItem(Icons.location_on, 2, "Map", iconSize),
                      navItem(Icons.person, 3, "Profile", iconSize),
                    ],
                  ),
                ),
              ),

              /// الزر العائم في المنتصف
              Positioned(
                top: 0,
                child: Container(
                  width: circleSize,
                  height: circleSize,
                  decoration: BoxDecoration(
                    color: const Color(0xff5669FF),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xff5669FF).withOpacity(0.4),
                        blurRadius: 25,
                        spreadRadius: 2,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.add_box,
                    color: Colors.white,
                    size: circleSize * 0.45,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget navItem(IconData icon, int index, String label, double iconSize) {
    bool active = currentIndex == index;

    return GestureDetector(
      onTap: () => onTabTapped(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: iconSize,
            color: active ? const Color(0xff5669FF) : Colors.grey,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: iconSize * 0.35,
              color: active ? const Color(0xff5669FF) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

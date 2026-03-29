import 'package:bookapp/Core/features/auth/SignUp.dart';
import 'package:bookapp/Core/features/auth/Signin.dart';
import 'package:bookapp/Core/features/pageview/widgets/imagepagbuilder.dart';
import 'package:flutter/material.dart';
import 'package:bookapp/Core/features/pageview/widgets/imagepagbuilder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Pageview extends StatefulWidget {
  const Pageview({super.key});

  @override
  State<Pageview> createState() => _PageviewState();
}

class _PageviewState extends State<Pageview> {
  final PageController imageController = PageController();
  final PageController textController = PageController();

  int currentPage = 0;

  final List<imagbuilder> pageviewimage = [
    imagbuilder(image: AssetImage("assets/images/iPhoneX.png")),
    imagbuilder(image: AssetImage("assets/images/iPhoneX2.png")),
    imagbuilder(image: AssetImage("assets/images/iPhoneX3.png")),
  ];

  final List<Textpaggeview> pageViewText = [
    Textpaggeview(
      Title: " Explore Upcoming and ",
      title2: " Nearby Events",
      subtitle:
          " In publishing and graphic design, Lorem is a placeholder text commonly ",
    ),
    Textpaggeview(
      Title: "  Web Have Modern",
      title2: "Events Calendar Feature",
      subtitle:
          " In publishing and graphic design, Lorem is a placeholder text commonly ",
    ),
    Textpaggeview(
      Title: "   To Look Up More Events",
      title2: " or Activities Nearby By Map",
      subtitle:
          " In publishing and graphic design, Lorem is a placeholder text commonly ",
    ),
  ];

  void goToPage(int index) {
    imageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );

    textController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  Widget buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: currentPage == index ? 12 : 8,
      height: currentPage == index ? 12 : 8,
      decoration: BoxDecoration(
        color: currentPage == index
            ? Colors.white
            : Colors.white.withOpacity(0.4),
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  void dispose() {
    imageController.dispose();
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          SizedBox(
            width: 0.8 * w,
            height: h,
            child: PageView.builder(
              controller: imageController,
              onPageChanged: (index) {
                setState(() => currentPage = index);

                textController.jumpToPage(index);
              },
              itemCount: pageviewimage.length,
              itemBuilder: (_, index) => pageviewimage[index],
            ),
          ),

          Container(
            width: double.infinity,
            height: h * 0.3,
            decoration: BoxDecoration(
              color: Color(0xFF5669FF),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(48),
                topRight: Radius.circular(48),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.9),
                  offset: Offset(0, -6),
                  blurRadius: 40,
                  spreadRadius: 15,
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.6),
                  offset: Offset(0, -10),
                  blurRadius: 60,
                  spreadRadius: 25,
                ),
              ],
            ),
            child: Column(
              children: [
                SizedBox(
                  width: w * 0.9,
                  height: h * 0.2,
                  child: PageView.builder(
                    controller: textController,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: pageViewText.length,
                    itemBuilder: (_, index) => pageViewText[index],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, Signin.routname);
                        },
                        child: Visibility(
                          visible: currentPage == pageViewText.length - 1
                              ? false
                              : true,
                          child: Text(
                            "Skip",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: h * 0.023,
                            ),
                          ),
                        ),
                      ),

                      const Spacer(),

                      /// المؤشر
                      Visibility(
                        visible: currentPage == pageViewText.length - 1
                            ? false
                            : true,
                        child: Row(
                          children: List.generate(
                            pageViewText.length,
                            (index) => buildDot(index),
                          ),
                        ),
                      ),

                      const Spacer(),

                      /// Next
                      TextButton(
                        onPressed: () {
                          if (currentPage < pageViewText.length - 1) {
                            goToPage(currentPage + 1);
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return Signin();
                                },
                              ),
                            );
                          }
                        },
                        child: Text(
                          "Next",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: h * 0.023,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Textpaggeview extends StatelessWidget {
  final String Title;
  final String? title2;
  final String subtitle;
  const Textpaggeview({
    super.key,
    required this.Title,
    this.title2,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final double h = MediaQuery.of(context).size.height;
    return Column(
      spacing: h * 0.01,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Text(
            Title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              shadows: [
                Shadow(
                  offset: Offset(2, 2), // اتجاه الظل
                  blurRadius: 4, // نعومة الظل
                  color: Colors.black54,
                ),
              ],
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title2 ?? "",
              style: TextStyle(
                color: Colors.white,
                fontSize: 19.sp,
                shadows: [
                  Shadow(
                    offset: Offset(2, 2), // اتجاه الظل
                    blurRadius: 4, // نعومة الظل
                    color: Colors.black54,
                  ),
                ],
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              " In publishing and graphic design, Lorem is\n a placeholder text commonly ",
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 10.sp,
                overflow: TextOverflow.ellipsis,
                shadows: [
                  Shadow(
                    offset: Offset(2, 2), // اتجاه الظل
                    blurRadius: 4, // نعومة الظل
                    color: Colors.black54,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

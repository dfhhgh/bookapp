import 'package:flutter/material.dart';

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
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Text(
            Title,
            style: TextStyle(
              color: Colors.white,
              fontSize: h * 0.03,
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
                fontSize: h * 0.03,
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
                fontSize: h * 0.02,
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

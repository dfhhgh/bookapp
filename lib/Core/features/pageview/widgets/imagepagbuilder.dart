import 'package:flutter/material.dart';

class imagbuilder extends StatelessWidget {
  final ImageProvider image;
  const imagbuilder({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    return Center(
      child: Container(
        width: 0.8 * w,
        height: 0.8 * h,
        decoration: BoxDecoration(image: DecorationImage(image: image)),
      ),
    );
  }
}

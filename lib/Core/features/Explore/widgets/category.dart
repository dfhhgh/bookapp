import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CategorySection extends StatelessWidget {
  const CategorySection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          _CategoryChip("Sports", Colors.red, sv: 'assets/images/sport.svg'),
          _CategoryChip("Music", Colors.orange, sv: 'assets/images/music.svg'),
          _CategoryChip(
            "Food",
            Colors.green,
            sv: 'assets/images/restrrunat.svg',
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String text;
  final Color color;
  final String sv;
  const _CategoryChip(this.text, this.color, {required this.sv});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.all(Radius.circular(20.96)),
        boxShadow: [
          BoxShadow(
            color: color, // لون الإضاءة
            blurRadius: 16, // مدى التوهج
            spreadRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(children: [SvgPicture.asset(sv), Text(text)], spacing: 13),
      ),
    );
  }
}

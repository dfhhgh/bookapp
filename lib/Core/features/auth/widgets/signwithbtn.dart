import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class signbtn extends StatelessWidget {
  const signbtn({
    super.key,
    required this.w,
    required this.h,
    required this.Imageurl,
    required this.txt,
  });

  final double w;
  final double h;
  final String Imageurl;
  final String txt;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        width: w * 0.7,
        height: h * 0.06,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Row(
          spacing: w * 0.08,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(Imageurl, width: w * 0.08, height: h * 0.05),
            Text(
              txt,
              style: TextStyle(color: Colors.black, fontSize: 14.sp),
            ),
          ],
        ),
      ),
    );
  }
}

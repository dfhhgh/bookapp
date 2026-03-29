import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class submitbutton extends StatelessWidget {
  final String? Function()? event;
  final String txt;
  const submitbutton({
    super.key,
    required this.w,
    required this.h,
    this.event,
    required this.txt,
    this.fg,
  });

  final double w;
  final double h;
  final GlobalKey<FormState>? fg;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: event,
      child: Container(
        width: w * 0.7,
        height: h * 0.06,
        decoration: BoxDecoration(
          color: Color(0xff5669FF),
          borderRadius: BorderRadius.all(Radius.circular(15)),
          boxShadow: [
            BoxShadow(
              color: Color(0xff5669FF).withOpacity(0.6), // لون الإضاءة
              blurRadius: 16, // مدى التوهج
              spreadRadius: 1, // انتشار الضوء
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 2),
            Text(
              txt,
              style: TextStyle(
                fontSize: 18.sp,
                fontFamily: "Airbnb Cereal App",
                fontWeight: FontWeight.w500,
              ),
            ),
            Spacer(flex: 1),
            Container(
              width: w * 0.09,
              height: w * 0.09,

              child: SvgPicture.asset("assets/images/arrow.svg"),
            ),
            SizedBox(width: w * 0.04),
          ],
        ),
      ),
    );
  }
}

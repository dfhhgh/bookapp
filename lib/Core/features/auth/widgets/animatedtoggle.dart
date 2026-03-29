import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class animatedtoggle extends StatelessWidget {
  const animatedtoggle({
    super.key,
    required this.animcon,
    required this.w,
    required Animation<Color?> animationColor,
  }) : _animationColor = animationColor;

  final AnimationController animcon;
  final double w;
  final Animation<Color?> _animationColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: w * 0.04,
      children: [
        InkWell(
          onTap: () {
            if (animcon.isCompleted) {
              animcon.reverse();
            } else {
              animcon.forward();
            }
          },
          child: SizedBox(
            width: w * 0.13,
            child: LayoutBuilder(
              builder: (context, constraints) {
                double trackWidth = constraints.maxWidth;
                double knobSize = 18;

                return Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    /// الشريط
                    AnimatedBuilder(
                      animation: _animationColor,
                      builder: (_, __) {
                        return Container(
                          height: 28,
                          decoration: BoxDecoration(
                            color: _animationColor.value,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        );
                      },
                    ),

                    /// الدائرة المتحركة
                    AnimatedBuilder(
                      animation: animcon,
                      builder: (_, __) {
                        return Transform.translate(
                          offset: Offset(
                            (trackWidth - knobSize) * animcon.value,
                            0,
                          ),
                          child: Container(
                            width: knobSize * 1.5,
                            height: knobSize * 1.5,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        Text(
          "Remember Me",
          style: TextStyle(color: Colors.black, fontSize: 12.sp),
        ),
      ],
    );
  }
}

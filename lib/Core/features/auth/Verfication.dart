import 'dart:async';

import 'package:bookapp/Core/features/Home/Home.dart';
import 'package:bookapp/Core/features/auth/SignUp.dart';
import 'package:bookapp/Core/features/auth/Signin.dart';
import 'package:bookapp/Core/features/auth/widgets/Infofeild.dart';
import 'package:bookapp/Core/features/auth/widgets/Password.dart';
import 'package:bookapp/Core/features/auth/widgets/Submitbutton.dart';
import 'package:bookapp/Core/features/auth/widgets/animatedtoggle.dart';
import 'package:bookapp/Core/features/auth/widgets/signwithbtn.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Verfication extends StatefulWidget {
  const Verfication({super.key});
  static final String routname = "verfication";

  @override
  State<Verfication> createState() => _VerficationState();
}

class _VerficationState extends State<Verfication>
    with TickerProviderStateMixin {
  late final AnimationController animcon;

  late final Animation<Color?> _animationColor;

  @override
  void initState() {
    super.initState();

    animcon = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _animationColor = ColorTween(
      begin: const Color(0xff747688),
      end: const Color(0xff5669FF),
    ).animate(CurvedAnimation(parent: animcon, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    animcon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          double w = constraints.maxWidth;
          double h = constraints.maxHeight;

          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: h),
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFFFEFEFE),
                      Color(0xFFECECFD),
                      Color(0xFFFEF2F9),
                      Color(0xFFE2E7FF),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      spacing: h * 0.03,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ListTile(
                            title: Text(
                              "Resset Password",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: w * 0.06,
                                fontFamily: "H4- Eventhub",
                              ),
                            ),
                          ),
                        ),

                        Forms(
                          w: w,
                          h: h,
                          animcon: animcon,
                          animationColor: _animationColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class Forms extends StatefulWidget {
  final double w;
  final double h;
  final Animation<Color?> animationColor;

  final AnimationController animcon;
  const Forms({
    super.key,
    required this.w,
    required this.h,
    required this.animcon,
    required this.animationColor,
  });

  @override
  State<Forms> createState() => _FormsState();
}

class _FormsState extends State<Forms> {
  final GlobalKey<FormState> formkey = GlobalKey();
  final TextEditingController pass = TextEditingController();
  final TextEditingController Email = TextEditingController();
  final TextEditingController user = TextEditingController();
  final TextEditingController confirmpass = TextEditingController();
  final ValueNotifier<int> seconds = ValueNotifier(30);
  late Timer timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (seconds.value == 0) {
        t.cancel();
      } else {
        seconds.value--;
      }
    });
  }

  void restartTimer() {
    timer.cancel();
    seconds.value = 30;
    startTimer();
  }

  @override
  void dispose() {
    Email.dispose();
    timer.cancel();
    confirmpass.dispose();
    pass.dispose();
    user.dispose();
    super.dispose();
  }

  // Stack
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formkey,
      child: Column(
        spacing: 24.sp,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(4, (index) {
              return otpBox();
            }),
          ),
          submitbutton(
            w: widget.w,
            h: widget.h,
            txt: "Continue",
            fg: formkey,
            event: () {
              if (formkey.currentState!.validate()) {
                Navigator.pushNamed(context, Home.routname);
              }
            },
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: widget.w * 0.02,
            children: [
              Text(
                "Re-send code in",
                style: TextStyle(fontSize: 14.sp, color: Colors.black),
              ),
              ValueListenableBuilder<int>(
                valueListenable: seconds,
                builder: (_, value, __) {
                  if (value == 0) {
                    return ElevatedButton(
                      onPressed: () {
                        seconds.value = 30;
                        restartTimer();
                      },
                      child: const Text("Resend Code"),
                    );
                  }

                  return Text(
                    "$value",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xff5669FF),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class otpBox extends StatelessWidget {
  const otpBox({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 55,
      height: 60,
      child: TextFormField(
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.black),
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: "",
          hintText: "_",

          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Color(0xff5669FF)),
          ),
        ),
      ),
    );
  }
}

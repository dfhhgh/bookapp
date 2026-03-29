import 'dart:async';

import 'package:bookapp/Core/features/Home/Home.dart';
import 'package:bookapp/Core/features/auth/SignUp.dart';
import 'package:bookapp/Core/features/auth/Signin.dart';
import 'package:bookapp/Core/features/auth/Verfication.dart';
import 'package:bookapp/Core/features/auth/widgets/Infofeild.dart';
import 'package:bookapp/Core/features/auth/widgets/Password.dart';
import 'package:bookapp/Core/features/auth/widgets/Submitbutton.dart';
import 'package:bookapp/Core/features/auth/widgets/animatedtoggle.dart';
import 'package:bookapp/Core/features/auth/widgets/signwithbtn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Resetpassword extends StatefulWidget {
  const Resetpassword({super.key});
  static final String routname = "resetpassword";

  @override
  State<Resetpassword> createState() => _ResetpasswordState();
}

class _ResetpasswordState extends State<Resetpassword>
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
                            subtitle: Text(
                              "Please enter your email address to\n request a password reset",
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

  @override
  void dispose() {
    Email.dispose();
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
          INfoField(
            controller: Email,
            prefix: Icons.mail_outline,
            hint: 'abc@email.com',
            validator: (value) {
              if (value!.isEmpty) {
                return "you can't leave this field empty";
              } else if (!value.contains("@")) {
                return "enter a valid email";
              }
            },
          ),

          submitbutton(
            w: widget.w,
            h: widget.h,
            txt: "SEND",
            fg: formkey,
            event: () {
              if (formkey.currentState!.validate()) {
                Navigator.pushNamed(context, Verfication.routname);
              }
            },
          ),
        ],
      ),
    );
  }
}

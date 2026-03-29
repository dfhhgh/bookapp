import 'package:bookapp/Core/features/Home/Home.dart';
import 'package:bookapp/Core/features/auth/ResetPassword.dart';
import 'package:bookapp/Core/features/auth/SignUp.dart';
import 'package:bookapp/Core/features/auth/widgets/Infofeild.dart';
import 'package:bookapp/Core/features/auth/widgets/Password.dart';
import 'package:bookapp/Core/features/auth/widgets/Submitbutton.dart';
import 'package:bookapp/Core/features/auth/widgets/animatedtoggle.dart';
import 'package:bookapp/Core/features/auth/widgets/signwithbtn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});
  static final String routname = "Signin";

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> with TickerProviderStateMixin {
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
                        Container(
                          width: w * 0.5,
                          height: w * 0.35,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage("assets/images/Lo.png"),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Sign in",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: w * 0.06,
                              fontFamily: "H4- Eventhub",
                            ),
                          ),
                        ),

                        Forms(
                          w: w,
                          h: h,
                          animcon: animcon,
                          animationColor: _animationColor,
                        ),

                        Text(
                          "OR",
                          style: TextStyle(
                            color: Color(0xff747688),
                            fontSize: 19.sp,
                          ),
                        ),
                        signbtn(
                          w: w,
                          h: h,
                          Imageurl: 'assets/images/icons8-google-48 (1).png',
                          txt: 'Login with Google',
                        ),
                        signbtn(
                          w: w,
                          h: h,
                          Imageurl: 'assets/images/Facebook.png',
                          txt: 'Login with Facebook',
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don’t have an account?",
                              style: TextStyle(color: Colors.black),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, Signup.routname);
                              },
                              child: Text(
                                " Sign up",
                                style: TextStyle(color: Color(0xff5669FF)),
                              ),
                            ),
                          ],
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
  final TextEditingController user = TextEditingController();

  @override
  void dispose() {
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
            controller: user,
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
          Password(
            controller: pass,
            hint: "Your Password",
            validator: (value) {
              if (value!.isEmpty) {
                return "you can't leave this field empty";
              } else if (value.length < 8) {
                return "the password can't be less than 8 characters";
              }
            },
          ),
          Row(
            children: [
              animatedtoggle(
                animcon: widget.animcon,
                w: widget.w,
                animationColor: widget.animationColor,
              ),
              Spacer(),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, Resetpassword.routname);
                },
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(color: Colors.black, fontSize: 12.sp),
                ),
              ),
            ],
          ),
          submitbutton(
            w: widget.w,
            h: widget.h,
            txt: 'SIGN IN',
            fg: formkey,
            event: () {
              if (formkey.currentState!.validate()) {
                Navigator.pushNamed(context, Home.routname);
              }
            },
          ),
        ],
      ),
    );
  }
}

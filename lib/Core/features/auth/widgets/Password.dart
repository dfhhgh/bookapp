import 'package:flutter/material.dart';

class Password extends StatefulWidget {
  final TextEditingController controller;

  final String hint;
  final String? Function(String?)? validator;

  const Password({
    super.key,
    required this.controller,

    required this.hint,
    this.validator,
  });

  @override
  State<Password> createState() => _PasswordState();
}

class _PasswordState extends State<Password> {
  late FocusNode _focusNode;
  bool isFocused = false;
  bool ishidden = true;
  IconData suffix = Icons.visibility_off_sharp;
  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() => isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: _focusNode,
      validator: widget.validator,
      controller: widget.controller,
      obscureText: ishidden,
      style: TextStyle(color: Colors.black),
      decoration: InputDecoration(
        prefixIcon: Icon(
          Icons.lock_outlined,

          color: isFocused ? const Color(0xff2669FF) : Colors.black,
          shadows: [
            BoxShadow(
              color: Colors.black.withOpacity(0.8), // باهت جدا
              blurRadius: 30, // نعومة عالية
              spreadRadius: 0,
              offset: Offset(0, 5),
            ),
          ],
        ),

        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              if (ishidden == true) {
                ishidden = false;
                suffix = Icons.visibility_sharp;
              } else {
                ishidden = true;
                suffix = Icons.visibility_off_sharp;
              }
            });
          },
          icon: Icon(
            suffix,
            color: isFocused ? const Color(0xff2669FF) : Colors.black,
          ),
        ),
        hintText: widget.hint,
        hintStyle: TextStyle(color: Color(0xff747688)),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xff2669FF)),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class INfoField extends StatefulWidget {
  final TextEditingController controller;
  final IconData? prefix;
  final String hint;
  final String? Function(String?)? validator;

  const INfoField({
    super.key,
    required this.controller,
    this.prefix,
    required this.hint,
    this.validator,
  });

  @override
  State<INfoField> createState() => _INfoFieldState();
}

class _INfoFieldState extends State<INfoField> {
  late FocusNode _focusNode;
  bool isFocused = false;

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
      style: TextStyle(color: Colors.black),

      decoration: InputDecoration(
        prefixIcon: Icon(
          widget.prefix,
          color: isFocused ? const Color(0xff2669FF) : Colors.black,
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

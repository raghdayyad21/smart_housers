import 'package:flutter/material.dart';

class CustomTextFeild extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool isPassword;
  final TextInputType input_type;
  final String? Function(String?)?customValidaor;
  const CustomTextFeild({
    super.key,
    required this.hint,
    required this.customValidaor,
    required this.icon,
    this.input_type = TextInputType.text,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField
(
      validator: customValidaor,
     
      keyboardType: input_type,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.lightBlue),
        ),
        filled: true,

        fillColor: Color.fromARGB(175, 238, 235, 235),
        suffixIconColor: Colors.grey,
        suffixIcon: Icon(icon),
      ),
    );
  }
}

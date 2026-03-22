import 'package:evently/core/AppColor.dart';
import 'package:flutter/material.dart';
typedef Validator =String? Function(String?)?;


class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final Validator? validator;
  final  bool? obscureText;
  final IconData?prefixicon;
  final IconData?sufficIcon;
  final  String?  labelText;
  final int? maxlines;
  const CustomTextFormField({super.key,
    required this.controller,
    this.validator,
    this.sufficIcon,
    this.obscureText,
    this.prefixicon,
    required this.labelText,
    this.maxlines
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator:  validator   ,
      autovalidateMode:AutovalidateMode.onUserInteraction ,
      obscureText: obscureText?? false,
      maxLines: maxlines,
      decoration: InputDecoration(
          prefixIcon:prefixicon== null ? null:Icon(prefixicon,),
          suffixIcon: sufficIcon == null ? null:Icon(sufficIcon),
          labelText: labelText,
          alignLabelWithHint: true
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/app_theme.dart';

class DefultTextFiled extends StatefulWidget {
  const DefultTextFiled(

      {super.key
      , this.isPassword=false,
        this.validator,
        required this.hintText,
        this.controller,
        required this.label,
        this.onTap,
        this.textInputAction,});
final bool isPassword;
final String label;
final String hintText;
final String? Function(String?)? validator;
final TextInputAction? textInputAction;
final void Function()? onTap;
final TextEditingController? controller;

  @override
  State<DefultTextFiled> createState() => _DefultTextFiledState();
}

class _DefultTextFiledState extends State<DefultTextFiled> {
  bool isOb=false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,style: Theme.of(context).textTheme.titleMedium,),
        SizedBox(height: 5.h,),
        Container(
          child: TextFormField(
            style: TextStyle(color: Colors.black),
            controller:widget.controller ,
            onTap: widget.onTap,
            obscureText: isOb,
            textInputAction:widget.textInputAction ,
            validator:widget.validator ,
            decoration: InputDecoration(
              hintStyle: TextStyle(color:Colors.black54),
              filled: true,
              fillColor: AppTheme.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(
                  color: AppTheme.white,
                  width: 2,
                ),
              ),
              suffixIcon:widget.isPassword? IconButton(onPressed: (){
                isOb=!isOb;
                setState(() {
                });
              }, icon:Icon(
                  isOb ?
                  Icons.visibility_off_outlined:
                  Icons.visibility_outlined),color: Colors.black54,
              ):null,

              hintText: widget.hintText,
            ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
      ],
    );
  }
}

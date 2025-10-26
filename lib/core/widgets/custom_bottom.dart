import 'package:flutter/material.dart';

import '../resources/app_theme.dart';

class CustomBottom extends StatelessWidget {
  const CustomBottom({super.key,required this.label,required this.onPressed});
final String label;
final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.white,
          borderRadius:BorderRadius.circular(15) ),
      child:ElevatedButton(onPressed: onPressed,
          child: Text(label,style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontSize: 20,color: AppTheme.primary
          ),)
      ) ,
    );
  }
}

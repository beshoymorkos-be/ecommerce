import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme{
  static const Color primary=Color(0xFF004182);
  static const Color white=Color(0xFFFFFFFF);
  static const Color blueD=Color(0xFF06004F);




  static ThemeData themeWhite=ThemeData(
    textTheme: TextTheme(
      titleLarge: TextStyle(fontSize: 24.sp,color: white,fontWeight: FontWeight.w600),
      titleSmall: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w300,color: white),
      titleMedium: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.w500,color: white),
    ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        backgroundColor: primary,
        selectedItemColor: primary,
        unselectedItemColor: white,
        showSelectedLabels: false,
        showUnselectedLabels: false,


      )
  );
}
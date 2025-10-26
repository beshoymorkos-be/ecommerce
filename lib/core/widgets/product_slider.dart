import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductSlider extends StatelessWidget {
  const ProductSlider({
    required this.items,super.key});
  final  List<Widget>? items;
  @override
  Widget build(BuildContext context) {

    return  CarouselSlider(
      items: items,
      options: CarouselOptions(
        height: 300.h,
        autoPlayInterval: const Duration(seconds: 3),
        enlargeCenterPage: false,
        viewportFraction: 1.0,
        enableInfiniteScroll: true,
      ),
    );
  }
}

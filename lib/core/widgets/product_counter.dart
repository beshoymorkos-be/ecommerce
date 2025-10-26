import 'package:commerce/core/resources/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCounter extends StatefulWidget {
  const ProductCounter({super.key, required this.intCount
    ,required this.onIncurment,required this.onDecurment});
  final int intCount;
  final  void Function(int) onIncurment;
  final  void Function(int) onDecurment;

  @override
  State<ProductCounter> createState() => _ProductCounterState();
}

class _ProductCounterState extends State<ProductCounter> {
  late int _counter=widget.intCount;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120.w,
      height: 40.h,
      padding:EdgeInsets.symmetric(horizontal: 10,vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppTheme.primary
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(onTap:(){
            if(_counter==1)return;
            setState(() {
              _counter--;
            });
            widget.onDecurment(_counter);
          },
              child: Icon(Icons.remove_circle_outline,color: Colors.white,)),
          Text('$_counter',style: Theme.of(context).textTheme.titleMedium,),
          InkWell(onTap: () {
            setState(() {
              _counter++;
            });
            widget.onIncurment(_counter);
          },
              child: Icon(Icons.add_circle_outline,color: Colors.white,)),

        ],
      ),
    );
  }
}

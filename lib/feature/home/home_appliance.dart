import 'package:flutter/material.dart';

class HomeAppliance extends StatelessWidget {
  const HomeAppliance({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height*0.14,
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
                child: Stack(
                  children: [
                    Image.asset('assets/images/Frame 9.png',
                      height: 122,width: 158,fit:BoxFit.fill,),
                    Positioned(right: 20,top: 20,
                        child: ImageIcon(
                        AssetImage('assets/images/Group 17.png',
                        )
                    )
                    )
                  ],
                ),
              );
            },),
          )
        ],
      ),
    );
  }
}

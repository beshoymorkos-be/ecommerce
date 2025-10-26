
import 'package:commerce/core/resources/selected_icons.dart';
import 'package:commerce/feature/home/category_home.dart';
import 'package:commerce/feature/home/home_details.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {
  static const routeName = 'home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

   int currentIndex=0;
  final List<Widget>tabs=[
    HomeDetails(),
    CategoryHome(),
    CategoryHome(),
    CategoryHome(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20))
            ),
      child: BottomNavigationBar(
        currentIndex:currentIndex ,
        onTap: (index) {

          setState(() {
           currentIndex=index;

          });
        },
          items: [
        BottomNavigationBarItem(icon: currentIndex==0?SelectedIcons(imageName: 'assets/images/Vector1.png'):
        ImageIcon(AssetImage('assets/images/Vector1.png')), label: ''),
        BottomNavigationBarItem(icon: currentIndex==1?SelectedIcons(imageName: 'assets/images/category (1) 3.png'):
        ImageIcon(AssetImage('assets/images/category (1) 3.png')), label: ''),
        BottomNavigationBarItem(icon:currentIndex==2?SelectedIcons(imageName: 'assets/images/heart (3) 3.png'):
    ImageIcon(AssetImage('assets/images/heart (3) 3.png')), label: ''),
        BottomNavigationBarItem(icon:currentIndex==3?SelectedIcons(imageName: 'assets/images/Vector.png'):
        ImageIcon(AssetImage('assets/images/Vector.png')), label: ''),
      ]),
      )
    );
  }
}
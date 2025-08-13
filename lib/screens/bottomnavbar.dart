import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food_app/screens/card.dart';
import 'package:food_app/screens/home.dart';
import 'package:food_app/screens/profile.dart';
//import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentindex = 0;
  List<Widget> page = [MyHome(), MyCard(), MyProfile()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentindex, children: page),
      bottomNavigationBar: ConvexAppBar(
        // fixedColor: Color(0xffFC6E2A),
        //selectedItemColor: Color(0xfffc6e2a),
        // curve: Curves.easeInCirc,
        //activeColor: Color(0xfffc6e2a),
        backgroundColor: Colors.white,
        color: Colors.black,
        items: [
          TabItem(icon: Icon(Icons.home), title: 'Home'),
          TabItem(icon: Icon(CupertinoIcons.cart), title: 'Cart'),
          TabItem(icon: Icon(Icons.person), title: 'Profile'),
        ],

        initialActiveIndex: currentindex,
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
      ),
    );
  }
}

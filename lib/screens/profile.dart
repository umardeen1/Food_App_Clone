import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:food_app/uihelper/uihelper.dart';

class MyProfile extends StatelessWidget {
  const MyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 40),
            Row(
              children: [
                SizedBox(width: 20),
                Image.asset("assets/images/backicon.png"),
                UiHelper.CustomText(
                  text: "Profile",
                  fontsize: 17,
                  color: Colors.black,
                  fontweight: FontWeight.normal,
                ),
                SizedBox(width: 250),
                CircleAvatar(
                  backgroundColor: Color(0xffECF0F4),
                  child: Icon(Icons.more_horiz),
                ),
              ],
            ),
            SizedBox(height: 20),

            Row(
              children: [
                SizedBox(width: 20),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Color(0xffFFC6AE),
                      child: ClipOval(
                        child: Image.asset(
                          "assets/images/umar.png",
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    UiHelper.CustomText(
                      text: "Umar Deen",
                      fontsize: 20,
                      color: Colors.black,
                      fontweight: FontWeight.bold,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 40),
            Container(
              height: 136,
              width: 375,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xffF6F8FA),
              ),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Row(
                    children: [
                      SizedBox(width: 20),
                      CircleAvatar(
                        child: Icon(Icons.person, color: Color(0xffFB6F3D)),
                        backgroundColor: Colors.white,
                      ),
                      SizedBox(width: 20),
                      UiHelper.CustomText(
                        text: "Personal Info",
                        fontsize: 16,
                        color: Color(0xff32343E),
                        fontweight: FontWeight.normal,
                      ),
                      SizedBox(width: 170),
                      UiHelper.CustomImage(img: "rightarr.png"),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      SizedBox(width: 20),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.map_outlined,
                          color: Color(0xff413DFB),
                        ),
                      ),
                      SizedBox(width: 20),
                      UiHelper.CustomText(
                        text: "Addresses",
                        fontsize: 16,
                        color: Color(0xff32343E),
                        fontweight: FontWeight.normal,
                      ),
                      SizedBox(width: 190),
                      UiHelper.CustomImage(img: "rightarr.png"),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),

            Container(
              height: 248,
              width: 375,
              decoration: BoxDecoration(
                color: Color(0xffF6F8FA),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      SizedBox(width: 20),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(
                          CupertinoIcons.cart,
                          color: Color(0xff369BFF),
                        ),
                      ),
                      SizedBox(width: 20),
                      UiHelper.CustomText(
                        text: "Cart",
                        fontsize: 16,
                        color: Color(0xff32343E),
                        fontweight: FontWeight.normal,
                      ),
                      SizedBox(width: 240),
                      UiHelper.CustomImage(img: "rightarr.png"),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      SizedBox(width: 20),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(
                          CupertinoIcons.bell,
                          color: Color(0xffFFAA2A),
                        ),
                      ),
                      SizedBox(width: 20),
                      UiHelper.CustomText(
                        text: "Notification",
                        fontsize: 16,
                        color: Color(0xff32343E),
                        fontweight: FontWeight.normal,
                      ),
                      SizedBox(width: 180),
                      UiHelper.CustomImage(img: "rightarr.png"),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      SizedBox(width: 20),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.settings, color: Color(0xff413DFB)),
                      ),
                      SizedBox(width: 20),
                      UiHelper.CustomText(
                        text: "Setting",
                        fontsize: 16,
                        color: Color(0xff32343E),
                        fontweight: FontWeight.normal,
                      ),
                      SizedBox(width: 215),
                      UiHelper.CustomImage(img: "rightarr.png"),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      SizedBox(width: 20),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.logout, color: Color(0xffFB4A59)),
                      ),
                      SizedBox(width: 20),
                      UiHelper.CustomText(
                        text: "Log Out",
                        fontsize: 16,
                        color: Color(0xff32343E),
                        fontweight: FontWeight.normal,
                      ),
                      SizedBox(width: 212),
                      UiHelper.CustomImage(img: "rightarr.png"),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

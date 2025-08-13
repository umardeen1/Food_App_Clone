import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food_app/uihelper/uihelper.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 40),
              Container(
                height: 49,
                width: 400,

                child: Row(
                  children: [
                    SizedBox(width: 20),
                    UiHelper.CustomImage(img: "Menu.png"),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SizedBox(width: 20),
                            UiHelper.CustomText(
                              text: "DELIVERY TO",
                              fontsize: 12,
                              color: Color(0XFFFC6E2A),
                              fontweight: FontWeight.bold,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            SizedBox(width: 20),
                            UiHelper.CustomText(
                              text: "Umar Lab office",
                              fontsize: 14,
                              color: Color(0xff676767),
                              fontweight: FontWeight.normal,
                            ),
                            Icon(Icons.arrow_drop_down),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(width: 130),
                    // UiHelper.CustomImage(img: "Cart1.png"),
                    Icon(CupertinoIcons.cart, color: Color(0xffFC6E2A)),
                  ],
                ),
              ),
              SizedBox(height: 40),
              Row(
                children: [
                  SizedBox(width: 20),
                  UiHelper.CustomText(
                    text: "Hey Umar,",
                    fontsize: 16,
                    color: Color(0xff1E1D1D),
                    fontweight: FontWeight.normal,
                  ),
                  UiHelper.CustomText(
                    text: " Good Afternoon!,",
                    fontsize: 16,
                    color: Color(0xff1E1D1D),
                    fontweight: FontWeight.bold,
                    fontfamily: "bold",
                  ),
                ],
              ),
              SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: TextField(
                  controller: TextEditingController(),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color(0xffe7ebf2),
                    hintText: "Search Dishes, Restaurants",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
              SizedBox(height: 40),
              Container(
                height: 120,
                width: 570,

                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(width: 20),
                        UiHelper.CustomText(
                          text: "All Categories",
                          fontsize: 20,
                          color: Colors.black,
                          fontweight: FontWeight.normal,
                        ),
                        SizedBox(width: 170),
                        UiHelper.CustomText(
                          text: "See All",
                          fontsize: 16,
                          color: Colors.black,
                          fontweight: FontWeight.normal,
                        ),
                        SizedBox(width: 10),
                        UiHelper.CustomImage(img: "rightarr.png"),
                      ],
                    ),
                    SizedBox(height: 20),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          SizedBox(width: 10),
                          Container(
                            height: 60,
                            width: 103,
                            decoration: BoxDecoration(
                              color: Color(0xffFFD27C),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Row(
                              children: [
                                SizedBox(width: 20),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: Image.asset(
                                    "assets/images/fire.jpeg",
                                    height: 40,
                                    width: 40,
                                  ),
                                ),
                                SizedBox(width: 20),
                                UiHelper.CustomText(
                                  text: "All",
                                  fontsize: 14,
                                  color: Colors.black,
                                  fontweight: FontWeight.bold,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 20),
                          Container(
                            height: 60,
                            width: 135,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.white,
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.asset(
                                    "assets/images/hotdog.jpeg",
                                    height: 44,
                                    width: 44,
                                  ),
                                ),
                                SizedBox(width: 20),
                                UiHelper.CustomText(
                                  text: "Hot Dog",
                                  fontsize: 14,
                                  color: Colors.black,
                                  fontweight: FontWeight.bold,
                                ),
                              ],
                            ),
                          ),

                          SizedBox(width: 20),
                          Container(
                            height: 60,
                            width: 135,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.white,
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.asset(
                                    "assets/images/burger.jpeg",
                                    height: 44,
                                    width: 44,
                                  ),
                                ),
                                SizedBox(width: 20),
                                UiHelper.CustomText(
                                  text: "Burger",
                                  fontsize: 14,
                                  color: Colors.black,
                                  fontweight: FontWeight.bold,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  SizedBox(width: 20),
                  UiHelper.CustomText(
                    text: "Open Restaurants",
                    fontsize: 20,
                    color: Colors.black,
                    fontweight: FontWeight.normal,
                  ),
                  SizedBox(width: 130),
                  UiHelper.CustomText(
                    text: "See All",
                    fontsize: 16,
                    color: Colors.black,
                    fontweight: FontWeight.normal,
                  ),
                  SizedBox(width: 10),
                  UiHelper.CustomImage(img: "rightarr.png"),
                ],
              ),
              Column(
                children: [
                  SizedBox(height: 20),
                  Container(
                    height: 137,
                    width: 375,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      "assets/images/rojresto.jpeg",
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      SizedBox(width: 20),
                      UiHelper.CustomText(
                        text: "Rose Garden Restaurant",
                        fontsize: 20,
                        color: Color(0xff181C2E),
                        fontweight: FontWeight.normal,
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      SizedBox(width: 20),
                      UiHelper.CustomText(
                        text: "Burger - Chiken - Riche - Wings",
                        fontsize: 14,
                        color: Color(0xffA0A5BA),
                        fontweight: FontWeight.normal,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      SizedBox(width: 20),
                      Icon(
                        Icons.star_border_outlined,
                        color: Color(0xffFF7622),
                      ),
                      SizedBox(width: 5),
                      UiHelper.CustomText(
                        text: "4.7",
                        fontsize: 16,
                        color: Color(0xff181C2E),
                        fontweight: FontWeight.bold,
                        fontfamily: "bold",
                      ),
                      SizedBox(width: 40),
                      Image.asset("assets/images/Delivery.png"),
                      SizedBox(width: 10),
                      UiHelper.CustomText(
                        text: "Free",
                        fontsize: 14,
                        color: Color(0xff181C2E),
                        fontweight: FontWeight.bold,
                      ),
                      SizedBox(width: 20),
                      Icon(
                        Icons.watch_later_outlined,
                        color: Color(0xffFF7622),
                      ),
                      SizedBox(width: 10),
                      UiHelper.CustomText(
                        text: "20 min",
                        fontsize: 14,
                        color: Color(0xff181C2E),
                        fontweight: FontWeight.bold,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),
              Container(
                height: 137,
                width: 375,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.asset(
                  "assets/images/dryfruit.jpeg",
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

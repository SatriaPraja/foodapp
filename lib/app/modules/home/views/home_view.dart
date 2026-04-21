import 'package:flutter/material.dart';
import 'package:food_app/constants.dart';

import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Deliver to',
                      style: TextStyle(fontSize: 14, color: Colors.grey[800]),
                    ),
                    Icon(Icons.keyboard_arrow_down_outlined)
                  ],
                ),
              ),
              Text(
                "4102  Pretty View Lane",
                style: TextStyle(
                  fontSize: 16,
                  color: primaryColor,
                ),
              )
            ],
          ),
          centerTitle: true,
          leading: Icon(Icons.menu),
          actions: [
            Container(
              width: 70,
              child: Image.asset(
                "assets/images/profil.png",
                fit: BoxFit.cover,
              ),
            )
          ],
        ),
        body: Container(
          margin: EdgeInsets.symmetric(horizontal: 25),
          child: ListView(
            children: [
              SizedBox(height: 30),
              Text(
                "What would you like to order",
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    width: context.width * 0.7,
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Find for food or restaurant...',
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Icon(
                      Icons.filter_list_rounded,
                      color: primaryColor,
                    ),
                  )
                ],
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  Container(
                    child: const SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          itemTipe(
                            icon: "assets/images/type1.png",
                            title: "Burger",
                          ),
                          itemTipe(
                            icon: "assets/images/type2.png",
                            title: "Donat",
                          ),
                          itemTipe(
                            icon: "assets/images/type3.png",
                            title: "Pizza",
                          ),
                          itemTipe(
                            icon: "assets/images/type4.png",
                            title: "Mexican",
                          ),
                          itemTipe(
                            icon: "assets/images/type5.png",
                            title: "Asian",
                          ),
                          itemTipe(
                            icon: "assets/images/type6.png",
                            title: "Turki",
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Featured Restaurants",
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Row(
                          children: [
                            Text(
                              "View All",
                              style: TextStyle(color: primaryColor),
                            ),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: primaryColor,
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        itemFeature(
                          image: "assets/images/feature1.png",
                          title: "McDonald's",
                        ),
                        itemFeature(
                          image: "assets/images/feature2.png",
                          title: "Starbuck's",
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(height: 10),
              Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Popular Items",
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        itemPopular(image: "assets/images/mie.png"),
                        itemPopular(image: "assets/images/pizza.png"),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                height: 400,
                color: Colors.grey,
              )
            ],
          ),
        ));
  }
}

class itemPopular extends StatelessWidget {
  final String image;

  const itemPopular({required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 20, top: 20, bottom: 20),
      height: 300,
      width: 200,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 200,
                height: 200,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    image,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.all(3),
                margin: EdgeInsets.all(10),
                width: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.attach_money_outlined,
                      color: primaryColor,
                      size: 20,
                    ),
                    
                    Text(
                      "5.50 ",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.fromLTRB(
                  140,
                  10,
                  10,
                  10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Icon(
                  Icons.favorite,
                  color: Colors.white,
                ),
              ),
              Container(
                padding: EdgeInsets.all(3),
                margin: EdgeInsets.only(top: 185, left: 10),
                width: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "4.5",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Icon(
                      Icons.star,
                      color: Colors.yellow,
                      size: 20,
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      "(25+)",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Salmon Salad",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Text(
                "Baked salmon fish",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 18,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class itemFeature extends StatelessWidget {
  final String image;
  final String title;
  const itemFeature({
    required this.image,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 20, top: 20, bottom: 20),
      height: 300,
      width: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.asset(
              image,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            padding: EdgeInsets.all(15),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      Icons.verified_rounded,
                      color: Colors.blue,
                    )
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.delivery_dining,
                      color: primaryColor,
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text("Free delivery"),
                    SizedBox(width: 15),
                    Icon(
                      Icons.history_toggle_off_rounded,
                      color: primaryColor,
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text("10-15 mins")
                  ],
                ),
                SizedBox(
                  height: 7,
                ),
                Row(
                  children: [
                    Container(
                      margin: EdgeInsets.only(right: 10),
                      padding: EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: Text("BURGER"),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(right: 10),
                      padding: EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: Text("CHICKEN"),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(right: 10),
                      padding: EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: Text("FASTFOOD"),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class itemTipe extends StatelessWidget {
  final String icon;
  final String title;
  const itemTipe({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10, bottom: 10, top: 5, left: 5),
      width: 80,
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 120,
            padding: EdgeInsets.all(5),
            child: Image.asset(
              icon,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(),
          ),
        ],
      ),
    );
  }
}

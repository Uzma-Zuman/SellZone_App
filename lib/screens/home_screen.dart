import 'package:flutter/material.dart';

import '../widgets/categoary_item.dart';
import '../widgets/product_card.dart';
import '../widgets/row_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 65,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: const Icon(Icons.home_outlined, color: Colors.grey),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.favorite_border, color: Colors.grey),
                onPressed: () {},
              ),
              const SizedBox(width: 40), // For floating button space
              IconButton(
                icon: const Icon(Icons.notifications_none, color: Colors.grey),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.person_outline, color: Colors.grey),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF0096D1),
        onPressed: () {},
        child: const Icon(Icons.lock_outline, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔹 Location + Notification
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: const [
                        Text(
                          "Store location",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontFamily: "Poppins",
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Mondolibug, Sylhet",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            fontFamily: "Poppins",
                          ),
                        ),
                      ],
                    ),
                    Stack(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.shopping_bag_outlined, size: 28),
                        ),
                        Positioned(
                          right: 6,
                          top: 6,
                          child: Container(
                            height: 16,
                            width: 16,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Text(
                                "1",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // 🔹 Search Bar
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: "Looking for shoes",
                    hintStyle: const TextStyle(fontFamily: "Poppins"),
                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),
                    contentPadding: const EdgeInsets.all(12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // 🔹 Categories
                SizedBox(
                  height: 60,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      categoryItem("assets/nike.png", "Nike", selected: true),
                      categoryItem("assets/puma.png", "Puma"),
                      categoryItem("assets/ua.png", "Under Armour"),
                      categoryItem("assets/adidas.png", "Adidas"),
                      categoryItem("assets/converse.png", "Converse"),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // 🔹 Popular Shoes Title
                rowTitle("Popular Shoes"),
                const SizedBox(height: 12),

                // 🔹 Popular Shoes Grid
                SizedBox(
                  height: 230,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      productCard(
                        img: "assets/shoe6.png",
                        tag: "BEST SELLER",
                        title: "Nike Jordan",
                        price: "\$493.00",
                      ),
                      productCard(
                        img: "assets/shoe4.png",
                        tag: "BEST SELLER",
                        title: "Nike Air Max",
                        price: "\$897.99",
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                rowTitle("New Arrivals"),
                const SizedBox(height: 12),

                productCard(
                  img: "assets/shoe5.png",
                  tag: "BEST CHOICE",
                  title: "Nike Air Jordan",
                  price: "\$849.69",
                  fullWidth: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  }
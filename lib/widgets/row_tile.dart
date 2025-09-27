
import 'package:flutter/material.dart';

Widget rowTitle(String title) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontFamily: "Poppins",
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      const Text(
        "See all",
        style: TextStyle(
          fontFamily: "Poppins",
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xFF0096D1),
        ),
      ),
    ],
  );
}
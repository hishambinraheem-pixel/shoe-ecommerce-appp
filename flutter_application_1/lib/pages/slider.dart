import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class AutoSlider extends StatelessWidget {
  final List<String> images = [
    "assets/nikr.jpg",
    "assets/puma.jpg",
    "assets/adida.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      items: images.map((item) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: DecorationImage(image: AssetImage(item), fit: BoxFit.cover),
          ),
        );
      }).toList(),
      options: CarouselOptions(
        height: 180,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 3),
        autoPlayAnimationDuration: Duration(milliseconds: 800),
        enlargeCenterPage: true,
        viewportFraction: 0.9,
      ),
    );
  }
}

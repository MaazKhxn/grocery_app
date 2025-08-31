import 'package:flutter/material.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final int maxStars;

  const RatingStars({
    Key? key,
    required this.rating,
    this.maxStars = 5,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Widget> stars = [];
    for (int i = 1; i <= maxStars; i++) {
      if (rating >= i) {
        stars.add(const Icon(Icons.star, size: 16, color: Colors.amber));
      } else if (rating > i - 1) {
        stars.add(const Icon(Icons.star_half, size: 16, color: Colors.amber));
      } else {
        stars.add(const Icon(Icons.star_border, size: 16, color: Colors.amber));
      }
    }
    return Row(children: stars);
  }
}

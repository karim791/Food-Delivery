import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';

class FavButton extends StatefulWidget {
  final double iconSize;
  final int index;
  const FavButton({super.key, required this.index, required this.iconSize});

  @override
  State<FavButton> createState() => _FavButtonState();
}

class _FavButtonState extends State<FavButton> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        setState(() {
          food[widget.index] = food[widget.index].copyWith(
            favFood: !food[widget.index].favFood,
          );
        });
      },
      icon: food[widget.index].favFood
          ? Icon(
              Icons.favorite,
              color: Colors.deepOrange,
              size: widget.iconSize,
            )
          : Icon(
              Icons.favorite_border,
              color: Colors.deepOrange,
              size: widget.iconSize,
            ),
    );
  }
}

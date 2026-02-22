import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/widgets/fav_button.dart';

class FoodItemCustom extends StatefulWidget {
  final int index;
  final FoodItem filteredItem;
  const FoodItemCustom({
    super.key,
    required this.filteredItem,
    required this.index,
  });

  @override
  State<FoodItemCustom> createState() => _FoodItemCustomState();
}

class _FoodItemCustomState extends State<FoodItemCustom> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        decoration: BoxDecoration(
          color: Colors.grey[300],
          border: Border.all(color: Colors.grey),
          borderRadius: const BorderRadius.all(Radius.circular(8.0)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.0),
                ),

                child: Stack(
                  children: [
                    Image.asset('assets/images/${widget.filteredItem.imgUrl}'),
                    Align(
                      alignment: Alignment.topRight,
                      child: FavButton(
                        index: widget.index,
                        iconSize: constraints.maxHeight * 0.11,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                widget.filteredItem.name,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              Text(
                "${widget.filteredItem.price} \$",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.deepOrange,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

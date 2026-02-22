import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/widgets/amount.dart';
import 'package:food_delivery_app/widgets/custom_button.dart';

import 'package:food_delivery_app/widgets/details_item.dart';
import 'package:food_delivery_app/widgets/fav_button.dart';

class FoodDetails extends StatelessWidget {
  final FoodItem foodItem;
  const FoodDetails({super.key, required this.foodItem});

  @override
  Widget build(BuildContext context) {
    // TextEditingController search = TextEditingController();
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    backgroundColor: Colors.grey[300],
                    leading: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 3,
                        horizontal: 8.0,
                      ),
                      child: CustomButton(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        iconData: Icons.chevron_left,
                      ),
                    ),
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Align(
                        alignment: Alignment.bottomCenter,
                        child: Image.asset(
                          'assets/images/${foodItem.imgUrl}',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    expandedHeight: MediaQuery.of(context).size.height * 0.4,
                    actions: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: FavButton(
                            index: food.indexOf(foodItem),
                            iconSize: MediaQuery.of(context).size.height * 0.03,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SliverPadding(
                    padding: EdgeInsetsGeometry.all(8.0),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.01,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              foodItem.name,
                              style: TextStyle(
                                fontSize: MediaQuery.of(
                                  context,
                                ).textScaler.scale(30),
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.02,
                        ),

                        IntrinsicHeight(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,

                            children: [
                              DetailsOfItem(
                                details1: 'Size',
                                details2: 'Medium',
                              ),
                              VerticalDivider(indent: 0, endIndent: 0),
                              DetailsOfItem(
                                details1: 'Calories',
                                details2: '150 Kcal',
                              ),
                              VerticalDivider(indent: 0, endIndent: 0),
                              DetailsOfItem(
                                details1: 'Cooking',
                                details2: '10-20 Min',
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.02,
                        ),
                        Text(
                          'a ground beef patty(often 80/20 mix for flavor) and a slice of melted cheese-Commonly American,cheddar,Swiss,or pepper jack',
                          style: TextStyle(
                            fontSize: MediaQuery.of(
                              context,
                            ).textScaler.scale(20),
                            color: Colors.grey[700],
                          ),
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 2,
                        ),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${foodItem.price} \$',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).textScaler.scale(30),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Amount(),
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.06,

              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7.0),
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height * 0.06,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepOrangeAccent,
                          ),
                          child: Text(
                            'Add To Cart',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: MediaQuery.of(
                                context,
                              ).textScaler.scale(20),
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                    FavButton(
                      index: food.indexOf(foodItem),
                      iconSize: MediaQuery.of(context).size.height * 0.04,
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                    Icon(
                      Icons.shopping_cart_checkout_outlined,
                      color: Colors.deepOrange,
                      size: MediaQuery.of(context).size.height * 0.04,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

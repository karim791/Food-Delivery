import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/pages/food_details.dart';

class Favorites extends StatefulWidget {
  const Favorites({super.key});

  @override
  State<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  @override
  Widget build(BuildContext context) {
    final List favList = food
        .where((fooditem) => fooditem.favFood == true)
        .toList();
    final size = MediaQuery.of(context).size;
    final isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    return favList.isEmpty
        ? Center(
            child: Text(
              'The Favorites is Empty',
              style: TextStyle(fontSize: 20),
            ),
          )
        : LayoutBuilder(
            builder: (context, constraints) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.of(context)
                          .push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  FoodDetails(foodItem: favList[index]),
                            ),
                          )
                          .then((value) {
                            setState(() {});
                          });
                    },
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/images/${favList[index].imgUrl}',
                              height: isLandScape
                                  ? constraints.maxHeight * 0.4
                                  : constraints.maxHeight * 0.11,
                            ),
                            SizedBox(width: size.height * 0.015),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    favList[index].name,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "${favList[index].price} \$",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.orangeAccent,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                final foodSelected = favList[index];

                                int selectedItem = food.indexOf(foodSelected);

                                setState(() {
                                  food[selectedItem] = food[selectedItem]
                                      .copyWith(favFood: false);
                                  favList.remove(index);
                                });
                              },

                              icon: Icon(
                                Icons.favorite,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                itemCount: favList.length,
              ),
            ),
          );
  }
}

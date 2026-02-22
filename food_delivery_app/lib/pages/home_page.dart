import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/categories_item.dart';
import 'package:food_delivery_app/models/food_item.dart';
import 'package:food_delivery_app/pages/food_details.dart';
import 'package:food_delivery_app/widgets/food_item_custom.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? choosenCategorey;
  bool selected = false;
  late List<FoodItem> filteredItem;

  @override
  void initState() {
    super.initState();
    filteredItem = food;
    choosenCategorey = null;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/images/amirali-mirhashemian-JqnuWlHmDfE-unsplash.jpg',
                  width: isLandScape ? size.width * 0.8 : size.width,
                  height: isLandScape ? size.height * 0.6 : size.height * 0.25,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(height: size.height * 0.01),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.1,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsetsDirectional.only(end: 10.0),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          if (choosenCategorey == categories[index].id ||
                              choosenCategorey == null) {
                            selected = !selected;
                          }

                          if (selected) {
                            choosenCategorey = categories[index].id;
                            filteredItem = food
                                .where(
                                  (item) => item.id == categories[index].id,
                                )
                                .toList();
                          } else {
                            choosenCategorey = null;
                            filteredItem = food;
                          }
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.0),
                          color: choosenCategorey == categories[index].id
                              ? Colors.deepOrange
                              : Colors.grey[300],
                        ),
                        child: Column(
                          children: [
                            Image.asset(
                              categories[index].img,
                              fit: BoxFit.contain,
                              height: MediaQuery.of(context).size.height * 0.07,
                            ),
                            Text(
                              categories[index].title,
                              style: TextStyle(
                                color: choosenCategorey == categories[index].id
                                    ? Colors.white
                                    : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.01),
              GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isLandScape ? 4 : 2,
                  mainAxisSpacing: size.height * 0.01,
                  crossAxisSpacing: size.width * 0.025,
                  childAspectRatio: 0.787,
                ),
                itemCount: filteredItem.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final FoodItem targetedFoodItem = food.firstWhere(
                    (item) => item.filteredId == filteredItem[index].filteredId,
                  );
                  int indexOfFiltered = food.indexOf(targetedFoodItem);
                  return InkWell(
                    onTap: () {
                      Navigator.of(context)
                          .push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  FoodDetails(foodItem: food[indexOfFiltered]),
                            ),
                          )
                          .then((value) {
                            setState(() {});
                          });
                    },
                    child: FoodItemCustom(
                      filteredItem: filteredItem[index],
                      index: indexOfFiltered,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

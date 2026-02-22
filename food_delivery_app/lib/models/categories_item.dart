import 'package:food_delivery_app/utilities/app_assets.dart';

class CategoriesItem {
  final String id;
  final String title;
  final String img;

  const CategoriesItem({
    required this.id,
    required this.title,
    required this.img,
  });
}

List<CategoriesItem> categories = [
  CategoriesItem(id: '1', title: 'Burger', img: AppAssets.burgerIcon),
  CategoriesItem(id: '2', title: 'Pizza', img: AppAssets.pizzaIcon),
  CategoriesItem(id: '3', title: 'Pasta', img: AppAssets.pastaIcon),
  CategoriesItem(id: '5', title: 'Burger', img: AppAssets.burgerIcon),
  CategoriesItem(id: '6', title: 'Pizza', img: AppAssets.pizzaIcon),
  CategoriesItem(id: '7', title: 'Pasta', img: AppAssets.pastaIcon),
];

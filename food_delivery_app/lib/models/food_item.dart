class FoodItem {
  final String name;
  final String imgUrl;
  final double price;
  final bool favFood;
  final String id;
  final String filteredId;

  const FoodItem({
    required this.name,
    required this.imgUrl,
    required this.price,
    required this.id,
    required this.filteredId,
    this.favFood = false,
  });

  FoodItem copyWith({
    String? name,
    String? imgUrl,
    double? price,
    bool? favFood,
    String? id,
    String? filteredId,
  }) {
    return FoodItem(
      name: name ?? this.name,
      imgUrl: imgUrl ?? this.imgUrl,
      price: price ?? this.price,
      favFood: favFood ?? this.favFood,
      id: id ?? this.id,
      filteredId: filteredId ?? this.filteredId,
    );
  }
}

List<FoodItem> food = [
  FoodItem(
    name: "Cheese Burger",
    imgUrl: "—Pngtree—group of fast food products_14008130.png",
    price: 9.99,
    id: '1',
    filteredId: 'Burger 1',
  ),
  FoodItem(
    name: "Pizza",
    imgUrl: "—Pngtree—pizza burgers and fast food_16263047.png",
    price: 8,
    id: '2',
    filteredId: 'Pizza 1',
  ),
  FoodItem(
    name: "Burger",
    imgUrl: "—Pngtree—group of fast food products_14008130.png",
    price: 7,
    id: '1',
    filteredId: 'Burger 2',
  ),
  FoodItem(
    name: "Compo Burger",
    imgUrl: "—Pngtree—pizza burgers and fast food_16263047.png",
    price: 10.0,
    id: '1',
    filteredId: 'Burger 3',
  ),
  FoodItem(
    name: "Checken Burger",
    imgUrl: "—Pngtree—group of fast food products_14008130.png",
    price: 9.99,
    id: '1',
    filteredId: 'Burger 4',
  ),
  FoodItem(
    name: "Pizza Hot",
    imgUrl: "—Pngtree—pizza burgers and fast food_16263047.png",
    price: 8,
    id: '2',
    filteredId: 'Pizza 2',
  ),
  FoodItem(
    name: "Pasta",
    imgUrl: "—Pngtree—group of fast food products_14008130.png",
    price: 7,
    id: '3',
    filteredId: 'Pasta 1',
  ),
  FoodItem(
    name: "Small Burger",
    imgUrl: "—Pngtree—pizza burgers and fast food_16263047.png",
    price: 10.0,
    id: '1',
    filteredId: 'Burger 5',
  ),
];

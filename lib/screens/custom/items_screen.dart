import 'package:flutter/material.dart';
import 'package:fundev_x/screens/custom/widget/category_card.dart';
import 'package:fundev_x/screens/custom/widget/item_card.dart';

import '../../model/item_model.dart';

class ItemsScreen extends StatefulWidget {
  const ItemsScreen({super.key});

  @override
  State<ItemsScreen> createState() => _ItemsScreenState();
}

class _ItemsScreenState extends State<ItemsScreen> {
  List<ItemModel> items = [
    ItemModel(
      name: "apple",
      price: 1.99,
      quantity: 10,
      imageUrl:
          "https://png.pngtree.com/png-vector/20231017/ourmid/pngtree-3d-red-apple-png-with-green-leaf-png-image_10201408.png",
      description: "this is a description",
    ),
    ItemModel(
      name: "orange",
      price: 2.99,
      quantity: 20,
      imageUrl:
          "https://media.istockphoto.com/id/477836156/photo/orange-fruit-isolated-on-white.jpg?s=612x612&w=0&k=20&c=NQYciPqF0kRqnDMx7Vy96Qhtx2c37OiKPXtjMR3Oy-Y=",
    ),
    ItemModel(
      name: "banana",
      price: 3.99,
      quantity: 12,
      imageUrl:
          "https://t3.ftcdn.net/jpg/00/09/08/54/360_F_9085486_EE5ha1cNDfYgSc23pWXLTwjyX0pP5zV9.jpg",
      description: "this is a description",
    ),
    ItemModel(
      name: "apple",
      price: 1.99,
      quantity: 10,
      imageUrl:
          "https://png.pngtree.com/png-vector/20231017/ourmid/pngtree-3d-red-apple-png-with-green-leaf-png-image_10201408.png",
      description: "this is a description",
    ),
    ItemModel(
      name: "orange",
      price: 2.99,
      quantity: 20,
      imageUrl:
          "https://media.istockphoto.com/id/477836156/photo/orange-fruit-isolated-on-white.jpg?s=612x612&w=0&k=20&c=NQYciPqF0kRqnDMx7Vy96Qhtx2c37OiKPXtjMR3Oy-Y=",
    ),
    ItemModel(
      name: "banana",
      price: 3.99,
      quantity: 12,
      imageUrl:
          "https://t3.ftcdn.net/jpg/00/09/08/54/360_F_9085486_EE5ha1cNDfYgSc23pWXLTwjyX0pP5zV9.jpg",
      description: "this is a description",
    ),
    ItemModel(
      name: "apple",
      price: 1.99,
      quantity: 10,
      imageUrl:
          "https://png.pngtree.com/png-vector/20231017/ourmid/pngtree-3d-red-apple-png-with-green-leaf-png-image_10201408.png",
      description: "this is a description",
    ),
    ItemModel(
      name: "orange",
      price: 2.99,
      quantity: 20,
      imageUrl:
          "https://media.istockphoto.com/id/477836156/photo/orange-fruit-isolated-on-white.jpg?s=612x612&w=0&k=20&c=NQYciPqF0kRqnDMx7Vy96Qhtx2c37OiKPXtjMR3Oy-Y=",
    ),
    ItemModel(
      name: "banana",
      price: 3.99,
      quantity: 12,
      imageUrl:
          "https://t3.ftcdn.net/jpg/00/09/08/54/360_F_9085486_EE5ha1cNDfYgSc23pWXLTwjyX0pP5zV9.jpg",
      description: "this is a description",
    ),
    ItemModel(
      name: "apple",
      price: 1.99,
      quantity: 10,
      imageUrl:
          "https://png.pngtree.com/png-vector/20231017/ourmid/pngtree-3d-red-apple-png-with-green-leaf-png-image_10201408.png",
      description: "this is a description",
    ),
    ItemModel(
      name: "orange",
      price: 2.99,
      quantity: 20,
      imageUrl:
          "https://media.istockphoto.com/id/477836156/photo/orange-fruit-isolated-on-white.jpg?s=612x612&w=0&k=20&c=NQYciPqF0kRqnDMx7Vy96Qhtx2c37OiKPXtjMR3Oy-Y=",
    ),
    ItemModel(
      name: "banana",
      price: 3.99,
      quantity: 12,
      imageUrl:
          "https://t3.ftcdn.net/jpg/00/09/08/54/360_F_9085486_EE5ha1cNDfYgSc23pWXLTwjyX0pP5zV9.jpg",
      description: "this is a description",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text("Items screen"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          SizedBox(
            height: size.height * 0.06,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              children: [
                CategoryCard(title: "Design"),
                CategoryCard(title: "Development"),
                CategoryCard(title: "Backend"),
                CategoryCard(title: "DevOps"),
              ],
            ),
          ),
          SizedBox(
            height: size.height * 0.5,
            child: ListView.separated(
              itemCount: items.length,

              separatorBuilder: (context, index) {
                return Divider();
              },

              itemBuilder: (context, index) {
               return ItemCard(item: items[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

}

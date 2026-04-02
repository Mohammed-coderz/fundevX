import 'package:flutter/material.dart';
import 'package:fundev_x/core/presentation/button/custom_button.dart';
import 'package:fundev_x/screens/items_screen/view/widget/item_card.dart';

import '../../../model/item_model.dart';

class GridviewScreen extends StatefulWidget {
  const GridviewScreen({super.key});

  @override
  State<GridviewScreen> createState() => _GridviewScreenState();
}

class _GridviewScreenState extends State<GridviewScreen> {
  List<ItemModel> items = [
    ItemModel(
      name: "apple",
      price: 1.99,
      quantity: 10,
      imageUrl:
          "https://media.istockphoto.com/id/477836156/photo/orange-fruit-isolated-on-white.jpg?s=612x612&w=0&k=20&c=NQYciPqF0kRqnDMx7Vy96Qhtx2c37OiKPXtjMR3Oy-Y=",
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
    return Scaffold(
      appBar: AppBar(
        title: Text("Gridview screen"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,

            /// items per row
            crossAxisSpacing: 10,

            /// space between coloumn
            mainAxisSpacing: 10,

            /// space between rows
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            return ItemCard(item: items[index]);
          },
        ),
      ),
    );
  }

  // Widget itemCard(BuildContext context, ItemModel item) {
  //   final size = MediaQuery.of(context).size;
  //   return Container(
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(25),
  //       color: Colors.blue.shade100,
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         ClipRRect(
  //           borderRadius: BorderRadiusGeometry.circular(16),
  //           child: Image.network(
  //             item.imageUrl,
  //             width: double.infinity,
  //             height: size.height * 0.2,
  //             fit: BoxFit.cover,
  //           ),
  //         ),
  //         Padding(
  //           padding: const EdgeInsets.all(8.0),
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               Text(item.name),
  //               Text(item.price.toString()),
  //             ],
  //           ),
  //         ),
  //         CustomButton(
  //           title: "add to cart",
  //           onPressed: () {
  //             print("pressed");
  //           },
  //           backgroundColor: Colors.green,
  //           titleColor: Colors.black,
  //         ),
  //       ],
  //     ),
  //   );
  // }
}

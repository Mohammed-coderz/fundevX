import 'package:flutter/material.dart';
import 'package:fundev_x/model/item_model.dart';

import '../../../../core/presentation/button/custom_button.dart';


class ItemCard extends StatelessWidget {
  final ItemModel item;
  const ItemCard({super.key,required this.item});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.blue.shade100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16),
            child: Image.network(
              item.imageUrl,
              width: double.infinity,
              height: size.height * 0.2,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text(item.name), Text(item.price.toString())],
            ),
          ),
          CustomButton(
            title: "add to cart",
            onPressed: () {
              print("pressed");
            },
            backgroundColor: Colors.green,
            titleColor: Colors.black,
          ),
        ],
      ),
    );
  }
}

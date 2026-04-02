import 'package:flutter/material.dart';

class NewScreen extends StatefulWidget {
  const NewScreen({super.key});

  @override
  State<NewScreen> createState() => _NewScreenState();
}

class _NewScreenState extends State<NewScreen> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text("New Screen"),
        centerTitle: true,
        leading: Icon(Icons.menu),
        actions: [Icon(Icons.language), Icon(Icons.search)],
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: height * 0.05),
            Container(
              width: width * 0.8,
              height: height * 0.15,
              decoration: BoxDecoration(
                color: Colors.amber,
                border: Border.all(),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Row(
                children: [
                  SizedBox(width: width * 0.05),
                  Container(
                    width: width * 0.2,
                    height: height * 0.1,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  SizedBox(width: width * 0.05),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("item name : apple"),
                      Text("item price : 50"),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/utils/database_helper.dart';

class ItemsScreenSqlite extends StatefulWidget {
  const ItemsScreenSqlite({super.key});

  @override
  State<ItemsScreenSqlite> createState() => _ItemsScreenSqliteState();
}

class _ItemsScreenSqliteState extends State<ItemsScreenSqlite> {
  final dbHelper = DatabaseHelper();
  List<Map<String, dynamic>> items = [];
  TextEditingController name = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController price = TextEditingController();


  void _refreshItems() async {
    final data = await dbHelper.getItems();
    setState(() {
      items = data;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _refreshItems();
  }

  void _addItem() async {
    await dbHelper.insertItem({
      "name": name.text,
      "description": description.text,
      "price": price.text,
    });
    _refreshItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("sqlite screen"), centerTitle: true),
      body: items.isEmpty
          ? Center(child: Text("there is no data"))
          : Column(
            children: [
              TextField(
                controller: name,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  hintText: "apple",
                  hintStyle: TextStyle(color: Colors.blue),
                  prefixIcon: Icon(Icons.person),
                  label: Text("Name"),
                ),
              ),
              SizedBox(height: 10,),
              TextField(
                controller: description,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  hintText: "red",
                  hintStyle: TextStyle(color: Colors.blue),
                  prefixIcon: Icon(Icons.person),
                  label: Text("description"),
                ),
              ),
              SizedBox(height: 10,),
              TextField(
                controller: price,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  hintText: "1.99",
                  hintStyle: TextStyle(color: Colors.blue),
                  prefixIcon: Icon(Icons.person),
                  label: Text("price"),
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                width: MediaQuery.of(context).size.width,
                child: ListView.separated(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return Container(
                        child: Column(
                          children: [
                            Text(items[index]["name"]),
                            Text(items[index]["description"]),
                            Text(items[index]["price"].toString()),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Divider();
                    },
                  ),
              ),
            ],
          ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        child: Icon(Icons.plus_one),
      ),
    );
  }
}

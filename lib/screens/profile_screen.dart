import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: Center(
        child: Container(
          height: size.height * 0.5,
          width: size.width * 0.8,
          decoration: BoxDecoration(
            color: Colors.blue.shade200,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              style: BorderStyle.solid,
              color: Colors.black,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(color: Colors.black, blurRadius: 10),
              BoxShadow(color: Colors.white, blurRadius: 10),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.02,
              vertical: size.height * 0.02,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: size.width * 0.12,
                      backgroundColor: Colors.blue.shade200,
                      backgroundImage: NetworkImage(
                        "https://upload.wikimedia.org/wikipedia/commons/b/b6/Image_created_with_a_mobile_phone.png",
                      ),
                    ),
                    SizedBox(width: size.width * 0.02),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("mohammed"),
                        Text("00962796133785"),
                        Text("mhmdsameer75@gmail.com"),
                      ],
                    ),
                  ],
                ),
                Divider(color: Colors.black, thickness: 2),
                SizedBox(height: size.height * 0.02),
                Container(
                  height: size.height * 0.05,
                  width: size.width * 0.7,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.grey.shade300,
                  ),
                  child: Center(child: Text("change profile")),
                ),
                SizedBox(height: size.height * 0.02),
                Container(
                  height: size.height * 0.05,
                  width: size.width * 0.7,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.grey.shade300,
                  ),
                  child: Center(child: Text("change password")),
                ),
                Spacer(),
                Container(
                  height: size.height * 0.05,
                  width: size.width * 0.7,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.red.shade200,
                  ),
                  child: Center(child: Text("logout")),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

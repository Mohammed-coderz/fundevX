import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color titleColor;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.backgroundColor = Colors.grey,
    this.titleColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return InkWell(
      onTap: onPressed,
      child: Container(
        width: size.width * 0.8,
        height: size.height * 0.04,
        decoration: BoxDecoration(
          borderRadius: BorderRadiusGeometry.circular(25),
          color: backgroundColor,
        ),
        child: Center(child: Text(title,style: TextStyle(color: titleColor))),
      ),
    );
  }
}

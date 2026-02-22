import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final IconData iconData;
  const CustomButton({super.key, required this.onTap, required this.iconData});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: IconButton(
        onPressed: onTap,
        icon: Icon(
          iconData,
          color: Colors.deepOrange,
          size: MediaQuery.of(context).size.height * 0.03,
        ),
      ),
    );
  }
}

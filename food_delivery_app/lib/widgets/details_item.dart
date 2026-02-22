import 'package:flutter/material.dart';

class DetailsOfItem extends StatelessWidget {
  final String details1;
  final String details2;
  const DetailsOfItem({
    super.key,
    required this.details1,
    required this.details2,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          details1,
          style: TextStyle(
            fontSize: MediaQuery.of(context).textScaler.scale(14),
            fontWeight: FontWeight.w300,
          ),
        ),
        // SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        Text(
          details2,
          style: TextStyle(
            fontSize: MediaQuery.of(context).textScaler.scale(18),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

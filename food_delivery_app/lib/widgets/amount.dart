import 'package:flutter/material.dart';

class Amount extends StatefulWidget {
  const Amount({super.key});

  @override
  State<Amount> createState() => _AmountState();
}

class _AmountState extends State<Amount> {
  int amount = 1;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.05,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              setState(() {
                if (amount > 1) amount--;
              });
            },
            icon: amount > 1
                ? Icon(Icons.remove)
                : Icon(Icons.remove, color: Colors.grey[400]),
          ),
          Text(amount.toString()),
          IconButton(
            onPressed: () {
              setState(() {
                amount++;
              });
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  Widget orderVoucherItem({required String name, required int voucher}) {
    return Column(
      children: [
        Text(
          '$voucher',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange,
          ),
        ),
        Text(
          name,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        ),
      ],
    );
  }

  Widget listTileItem(
    context, {
    required String name,
    required IconData icon,
    String? subTitle,
  }) {
    final isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    return LayoutBuilder(
      builder: (context, constraints) => ListTile(
        title: Text(name, style: TextStyle(fontSize: 24)),
        leading: Icon(
          icon,
          color: Colors.orange,
          size: isLandScape
              ? constraints.maxWidth * 0.04
              : constraints.maxWidth * 0.09,
        ),
        trailing: Icon(
          Icons.chevron_right,
          size: isLandScape
              ? constraints.maxWidth * 0.04
              : constraints.maxWidth * 0.09,
          color: Colors.orange,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Container(
                height: constraints.maxHeight * 0.25,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/571467967_2221330675054332_5857262115784261188_n.jpg',
                    ),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.02),
              const Text(
                'Kareem Mardy',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: size.height * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  orderVoucherItem(name: 'Orders', voucher: 50),
                  orderVoucherItem(name: 'Vouchers', voucher: 10),
                ],
              ),
              SizedBox(height: 16.0),
              Divider(),
              listTileItem(
                context,
                name: 'Orders',
                icon: Icons.shopping_cart_checkout,
              ),
              Divider(),
              listTileItem(
                context,
                name: 'Vouchers',
                icon: Icons.card_giftcard,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

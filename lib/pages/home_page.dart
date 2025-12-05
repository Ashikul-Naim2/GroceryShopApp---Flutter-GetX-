import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:groceryshop/components/grocery_item_tile.dart';
import 'package:groceryshop/model/cart_model.dart';
import 'package:groceryshop/pages/cart_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final CartModel cartModel = Get.put(CartModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => CartPage()),
        backgroundColor: Colors.black,
        child: Icon(Icons.shopping_bag),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text("Good morning,"),
          ),

          SizedBox(height: 4),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Let's order fresh items for you",
              style: GoogleFonts.notoSerif(
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          SizedBox(height: 24),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Divider(),
          ),

          SizedBox(height: 24),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text("Fresh Items", style: TextStyle(fontSize: 16)),
          ),

          SizedBox(height: 16),

          Expanded(
            child: Obx(() {
              return GridView.builder(
                itemCount: cartModel.shopItems.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1 / 1.3,
                ),
                itemBuilder: (context, index) {
                  return GroceryItemTile(
                    itemName: cartModel.shopItems[index][0],
                    itemPrice: cartModel.shopItems[index][1],
                    imagePath: cartModel.shopItems[index][2],
                    color: cartModel.shopItems[index][3],
                    onPressed: () {
                      cartModel.addItemToCart(index);
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

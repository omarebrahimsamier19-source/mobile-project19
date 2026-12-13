import 'package:flutter/material.dart';
import 'package:final_ieee/data/app_state.dart';
import 'package:final_ieee/screens/checkout.dart';
import 'package:final_ieee/screens/notifications.dart';

class CartPage extends StatefulWidget {
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  double shipping = 30;

  double get subTotal {
    double sum = 0;
    cart.value.forEach((book, quantity) {
      sum += double.parse(book["price"]!.substring(1)) * quantity;
    });
    return sum;
  }

  double get total => subTotal + shipping;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Cart",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => NotificationPage()),
              );
            },
            icon: const Icon(Icons.notifications_sharp, size: 30),
          ),
        ],
      ),

      body: ValueListenableBuilder(
        valueListenable: cart,
        builder: (context, items, child) {
          if (items.isEmpty) {
            return Center(child: Text("Your cart is empty"));
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                for (final item in items.entries)
                  buildItem(book: item.key, quantity: item.value),

                const SizedBox(height: 20),

                ListTile(
                  title: Text("Sub-total", style: TextStyle(color: Colors.grey)),
                  trailing: Text(
                    "\$ ${subTotal.toStringAsFixed(2)}",
                    style: TextStyle(fontSize: 16),
                  ),
                ),

                ListTile(
                  title: Text("VAT (%)", style: TextStyle(color: Colors.grey)),
                  trailing: Text("\$ 0.00", style: TextStyle(fontSize: 16)),
                ),

                ListTile(
                  title: Text("Shipping fee", style: TextStyle(color: Colors.grey)),
                  trailing: Text("\$ $shipping", style: TextStyle(fontSize: 16)),
                ),

                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "\$ ${total.toStringAsFixed(2)}",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15),
                MaterialButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => CheckoutPage(total: total),
                      ),
                    );
                  },
                  color: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 80),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Go To Checkout",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      SizedBox(width: 20),
                      Icon(Icons.arrow_forward_rounded, color: Colors.white),
                    ],
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildItem({
    required Map<String, String> book,
    required int quantity,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Image.asset(book["image"]!, width: 110, height: 110),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            book["title"]!,
                            maxLines: 1,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => removeFromCart(book),
                          child: Icon(Icons.delete, color: Colors.red),
                        ),
                        SizedBox(width: 8),
                      ],
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Text(
                          book["price"]!,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Spacer(),
                        quantityButton(Icons.remove, () {
                          if (quantity > 1) changeQuantity(book, -1);
                        }),
                        SizedBox(width: 10),
                        Text("$quantity"),
                        SizedBox(width: 10),
                        quantityButton(Icons.add, () => changeQuantity(book, 1)),
                        SizedBox(width: 8),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget quantityButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }
}

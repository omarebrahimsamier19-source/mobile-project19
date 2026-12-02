import 'package:final_ieee/Notifications.dart';
import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int quantity1 = 2;
  int quantity2 = 1;

  double price1 = 20.99;
  double price2 = 27.12;

  double shipping = 30;

  double get subTotal => (quantity1 * price1) + (quantity2 * price2);

  double get total => subTotal + shipping;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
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

      body: SingleChildScrollView(
        child: Column(
          children: [
            buildItem(
              image: 'assets/icons/Frame (15).png',
              title: "Regular Fit Slogan",
              price: price1,
              quantity: quantity1,
              onAdd: () {
                setState(() {
                  quantity1++;
                });
              },
              onRemove: () {
                if (quantity1 > 1) {
                  setState(() {
                    quantity1--;
                  });
                }
              },
            ),

            buildItem(
              image: 'assets/icons/Frame (14).png',
              title: "where are you",
              price: price2,
              quantity: quantity2,
              onAdd: () {
                setState(() {
                  quantity2++;
                });
              },
              onRemove: () {
                if (quantity2 > 1) {
                  setState(() {
                    quantity2--;
                  });
                }
              },
            ),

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
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "\$ ${total.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15),
            MaterialButton(
              onPressed: () {},
              color: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 100),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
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
          ],
        ),
      ),
    );
  }

  Widget buildItem({
    required String image,
    required String title,
    required double price,
    required int quantity,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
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
              child: Image.asset(image, width: 110, height: 110),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          title,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Icon(Icons.delete, color: Colors.red),
                      ],
                    ),

                    Spacer(),

                    Row(
                      children: [
                        Text(
                          "\$ $price",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        Spacer(),

                        GestureDetector(
                          onTap: onRemove,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(Icons.remove, size: 18),
                          ),
                        ),

                        SizedBox(width: 10),

                        Text("$quantity"),

                        SizedBox(width: 10),

                        GestureDetector(
                          onTap: onAdd,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(Icons.add, size: 18),
                          ),
                        ),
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
}

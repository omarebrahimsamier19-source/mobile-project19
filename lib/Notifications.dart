import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Notification",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: Colors.grey.shade100,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "Current",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            currentOrderCard(
              image: "assets/images/FFrame (3).png",
              name: "Carrie Fisher",
              status: "On the way",
              statusColor: Colors.blue,
              items: "1 items",
            ),
            const SizedBox(height: 25),
            const Text(
              "October 2021",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            orderItem(
              image: "assets/images/FFrame (1).png",
              title: "The Da vinci Code",
              status: "Delivered",
              statusColor: Colors.green,
              items: "1 items",
            ),
            orderItem(
              image: "assets/images/FFrame (2).png",
              title: "Carrie Fisher",
              status: "Delivered",
              statusColor: Colors.green,
              items: "5 items",
            ),
            orderItem(
              image: "assets/images/Image.png",
              title: "The Waiting",
              status: "Cancelled",
              statusColor: Colors.red,
              items: "2 items",
            ),
          ],
        ),
      ),
    );
  }
}

Widget currentOrderCard({
  required String image,
  required String name,
  required String status,
  required Color statusColor,
  required String items,
}) {
  return Container(
    padding: const EdgeInsets.all(12),
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade300,
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(
              image: AssetImage(image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Text(
                  status,
                  style: TextStyle(color: statusColor, fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 8),
                Text(
                  "• $items",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            )
          ],
        ),
      ],
    ),
  );
}

Widget orderItem({
  required String image,
  required String title,
  required String status,
  required Color statusColor,
  required String items,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade300,
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(
              image: AssetImage(image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    status,
                    style: TextStyle(color: statusColor, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "• $items",
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    ),
  );
}
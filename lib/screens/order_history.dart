import 'package:flutter/material.dart';
import 'package:final_ieee/data/database.dart';
import 'package:final_ieee/theme/app_theme.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Order History",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: getOrders(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Could not load orders"));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final orders = snapshot.data!;
          if (orders.isEmpty) return const Center(child: Text("No orders yet"));
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              final total = (order['total'] as num).toStringAsFixed(2);
              final date = (order['date'] as String).substring(0, 10);
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.receipt_long, color: AppColors.primary),
                  title: Text("Order #${order['id']}",
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  subtitle: Text("$date • ${order['address']}"),
                  trailing: Text("\$ $total",
                      style: const TextStyle(
                          color: AppColors.primary, fontWeight: FontWeight.bold)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:final_ieee/data/app_state.dart';

class CheckoutPage extends StatefulWidget {
  final double total;
  const CheckoutPage({super.key, required this.total});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  GlobalKey<FormState> key = GlobalKey();
  String payment = "Cash on delivery";

  Widget field(String label, TextInputType type) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        keyboardType: type,
        validator: (value) => value!.trim().isEmpty ? "Required" : null,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      ),
    );
  }

  void placeOrder() async {
    if (!key.currentState!.validate()) return;
    final navigator = Navigator.of(context);
    cart.value = {};
    await showDialog(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text("Order placed ✅"),
        content: const Text("Thank you for your order."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog), child: const Text("OK")),
        ],
      ),
    );
    navigator.popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checkout"), centerTitle: true),
      body: Form(
        key: key,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              field("Address", TextInputType.streetAddress),
              field("Phone", TextInputType.phone),
              for (final method in ["Cash on delivery", "Credit card"])
                ListTile(
                  leading: Icon(payment == method
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off),
                  title: Text(method),
                  onTap: () => setState(() => payment = method),
                ),
              const SizedBox(height: 20),
              Text("Total: \$ ${widget.total.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 20, fontWeight: .bold)),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: placeOrder, child: const Text("Place Order")),
            ],
          ),
        ),
      ),
    );
  }
}

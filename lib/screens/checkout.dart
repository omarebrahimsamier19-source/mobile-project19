import 'package:final_ieee/data/database.dart';
import 'package:flutter/material.dart';
import 'package:final_ieee/theme/app_theme.dart';
import 'package:final_ieee/widgets/form_fields.dart';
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
  final address = TextEditingController();
  final phone = TextEditingController();

  Widget field(String label, TextInputType type, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          fieldLabel(label),
          TextFormField(
            controller: controller,
            keyboardType: type,
            validator: (value) => value!.trim().isEmpty ? "Required" : null,
            decoration: boxDecoration("Your ${label.toLowerCase()}"),
          ),
        ],
      ),
    );
  }

  void placeOrder() async {
    if (!key.currentState!.validate()) return;
    final navigator = Navigator.of(context);
    await saveOrder(widget.total, address.text, phone.text);
    cart.value = {};
    if (!mounted) return;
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
      appBar: AppBar(title: const Text("Checkout", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)), centerTitle: true),
      body: Form(
        key: key,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              field("Address", TextInputType.streetAddress, address),
              field("Phone", TextInputType.phone, phone),
              for (final method in ["Cash on delivery", "Credit card"])
                ListTile(
                  leading: Icon(payment == method
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                      color: AppColors.primary),
                  title: Text(method,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  onTap: () => setState(() => payment = method),
                ),
              const SizedBox(height: 20),
              Text("Total: \$ ${widget.total.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 20, fontWeight: .bold)),
              const SizedBox(height: 20),
              MaterialButton(
                onPressed: placeOrder,
                color: AppColors.primary,
                minWidth: double.infinity,
                height: 50,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                child: const Text("Place Order",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

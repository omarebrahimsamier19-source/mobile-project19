import 'package:flutter/material.dart';
import 'package:final_ieee/data/database.dart';
import 'package:final_ieee/screens/order_history.dart';
import 'package:final_ieee/data/app_state.dart';
import 'package:final_ieee/widgets/book_widgets.dart';
import 'package:final_ieee/screens/login.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget profileItem(String image, String title, {VoidCallback? onTap}) {
    return ListTile(
      onTap: onTap,
      leading: Image.asset(image),
      title: Text(title, style: const TextStyle(fontSize: 16, fontWeight: .bold)),
      trailing: const Icon(Icons.keyboard_arrow_right_sharp, size: 35),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile", style: TextStyle(fontSize: 26, fontWeight: .bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 40),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: ListTile(
                leading: Image.asset('assets/icons/image (3).png'),
                title: Text(currentUserName, style: const TextStyle(fontSize: 16, fontWeight: .bold)),
                subtitle: Text(currentUserEmail, style: const TextStyle(color: Colors.grey)),
                trailing: TextButton(
                  onPressed: () async {
                    await logoutUser();
                    if (!context.mounted) return;
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const Login()),
                      (route) => false,
                    );
                  },
                  child: const Text("Logout", style: TextStyle(color: Colors.red)),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ValueListenableBuilder(
              valueListenable: darkMode,
              builder: (context, dark, _) => SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: const Text('Dark Mode', style: TextStyle(fontWeight: .bold)),
                value: dark,
                onChanged: (value) => darkMode.value = value,
              ),
            ),
            profileItem('assets/icons/Group (1).png', 'My Account'),
            profileItem('assets/icons/Group (2).png', 'Address'),
            profileItem('assets/icons/Group (3).png', 'Offers & Promos'),
            profileItem(
              'assets/icons/Group.png',
              'Your Favorites',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavoritesPage()),
              ),
            ),
            profileItem(
              'assets/icons/Group (4).png',
              'Order History',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OrderHistoryPage()),
              ),
            ),
            profileItem('assets/icons/Group (5).png', 'Help Center'),
          ],
        ),
      ),
    );
  }
}

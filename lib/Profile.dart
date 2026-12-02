import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  Widget profileItem(String image, String title) {
    return Container(
      width: double.infinity,
      height: 60,
      child: ListTile(
        leading: Image.asset(image),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: .bold,
          ),
        ),
        trailing: Icon(
          Icons.keyboard_arrow_right_sharp,
          size: 35,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Profile",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 80,
                  width: 380,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: ListTile(
                    leading: Image.asset('assets/icons/image (3).png'),
                    title: const Text(
                      "John Doe",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: .bold,
                      ),
                    ),
                    subtitle: const Text(
                      '(+1) 234 567 890',
                      style: TextStyle(color: Colors.grey),
                    ),
                    trailing: const Text(
                      "Logout",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              profileItem('assets/icons/Group (1).png', 'My Account'),
              const SizedBox(height: 5),
              profileItem('assets/icons/Group (2).png', 'Address'),
              const SizedBox(height: 5),
              profileItem('assets/icons/Group (3).png', 'Offers & Promos'),
              const SizedBox(height: 5),
              profileItem('assets/icons/Group.png', 'Your Favorites'),
              const SizedBox(height: 5),
              profileItem('assets/icons/Group (4).png', 'Order History'),
              const SizedBox(height: 5),
              profileItem('assets/icons/Group (5).png', 'Help Center'),
            ],
          ),
        ),
      ),
    );
  }
}
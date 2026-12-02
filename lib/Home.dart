import 'dart:async';
import 'package:flutter/material.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:final_ieee/Notifications.dart';
import 'package:final_ieee/Category.dart';
import 'package:final_ieee/Cart.dart';
import 'package:final_ieee/Profile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  PageController controller = PageController();
  int currentIndex = 0;
  int bottomIndex = 0;
  Timer? timer;

  List<Map<String, String>> offers = [
    {
      "title": "Special Offer",
      "discount": "Discount 25%",
      "image": "assets/images/immage.png",
    },
    {
      "title": "Special Offer",
      "discount": "Discount 25%",
      "image": "assets/images/immage.png",
    },
    {
      "title": "Special Offer",
      "discount": "Discount 25%",
      "image": "assets/images/immage.png",
    },
  ];

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 5), (_) {
      int nextPage = currentIndex + 1;
      if (nextPage >= offers.length) nextPage = 0;

      controller.animateToPage(
        nextPage,
        duration: const Duration(seconds: 1),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      homePage(),
      CategoryPage(),
      CartPage(),
      ProfilePage(),
    ];

    return Scaffold(
      body: pages[bottomIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: bottomIndex,
        selectedItemColor: const Color(0xff54408C),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            bottomIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.list_alt_rounded), label: "Category"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget homePage() {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.search, size: 30),
        title: const Text(
          "Home",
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
            const SizedBox(height: 20),

            SizedBox(
              height: 150,
              child: PageView.builder(
                controller: controller,
                itemCount: offers.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.only(left: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[500],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 18),
                              Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  offers[index]["title"]!,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  offers[index]["discount"]!,
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 140,
                          height: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: AssetImage(offers[index]["image"]!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            DotsIndicator(
              dotsCount: offers.length,
              position: currentIndex.toDouble(),
              decorator: DotsDecorator(
                size: const Size.square(9.0),
                activeSize: const Size(18.0, 9.0),
                activeColor: const Color(0xff54408C),
                activeShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0)),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: const [
                  Text('Top of Week',
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Spacer(),
                  Text('See All',
                      style: TextStyle(fontSize: 16, color: Colors.deepPurple)),
                ],
              ),
            ),

            SizedBox(
              height: 220,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  BookItem(
                    image: "assets/images/Mask Group (2).png",
                    title: "The Kite Runner",
                    price: "\$14.99",
                    bottomSheetImage: "assets/images/Auto Layout Vertical.png",
                  ),
                  BookItem(
                    image: "assets/images/Mask Group.png",
                    title: "The Kite Runner",
                    price: "\$20.99",
                    bottomSheetImage: "assets/images/Auto Layout Vertical.png",
                  ),
                  BookItem(
                    image: "assets/images/Mask Group (1).png",
                    title: "The Kite Runner",
                    price: "\$20.99",
                    bottomSheetImage: "assets/images/Auto Layout Vertical.png",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: const [
                  Text('Best Vendors',
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Spacer(),
                  Text('See All',
                      style: TextStyle(fontSize: 16, color: Colors.deepPurple)),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Image.asset("assets/images/Frame (6).png"),
                  const SizedBox(width: 10),
                  Image.asset("assets/images/Frame (7).png"),
                  const SizedBox(width: 10),
                  Image.asset("assets/images/Frame (8).png"),
                  const SizedBox(width: 10),
                  Image.asset("assets/images/Frame (9).png"),
                  const SizedBox(width: 10),
                  Image.asset("assets/images/Frame (6).png"),
                  const SizedBox(width: 10),
                  Image.asset("assets/images/Frame (7).png"),
                  const SizedBox(width: 10),
                  Image.asset("assets/images/Frame (8).png"),
                  const SizedBox(width: 10),
                  Image.asset("assets/images/Frame (9).png"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Authors
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: const [
                  Text('Authors',
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Spacer(),
                  Text('See All',
                      style: TextStyle(fontSize: 16, color: Colors.deepPurple)),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Column(
                    children: [
                      Image.asset("assets/icons/Image.png"),
                      const SizedBox(height: 5),
                      const Text("John Freeman",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const Text('Writer', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(width: 40),
                  Column(
                    children: [
                      Image.asset("assets/icons/image (1).png"),
                      const SizedBox(height: 5),
                      const Text("Richard Perston",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const Text('Writer', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(width: 40),
                  Column(
                    children: [
                      Image.asset("assets/icons/image (2).png"),
                      const SizedBox(height: 5),
                      const Text("Abraham verghese",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const Text('Novelist', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(width: 40),
                  Column(
                    children: [
                      Image.asset("assets/icons/Image.png"),
                      const SizedBox(height: 5),
                      const Text("John Freeman",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const Text('Writer', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class BookItem extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final String bottomSheetImage;

  const BookItem({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.bottomSheetImage,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: 200,
                      height: 250,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                          image: AssetImage(image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Image.asset(bottomSheetImage),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff54408C),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding:
                                const EdgeInsets.symmetric(vertical: 15),
                              ),
                              child: const Text(
                                "Continue shopping",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xffFAF9FD),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding:
                                const EdgeInsets.symmetric(vertical: 15),
                              ),
                              child: const Text(
                                "View cart",
                                style: TextStyle(
                                    color: Color(0xff54408C), fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(left: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              maxLines: 1,
            ),
            const SizedBox(height: 4),
            Text(
              price,
              style: const TextStyle(
                  color: Color(0xff54408C), fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
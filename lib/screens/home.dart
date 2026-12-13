import 'dart:async';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:final_ieee/data/books.dart';
import 'package:final_ieee/widgets/book_widgets.dart';
import 'package:final_ieee/theme/app_theme.dart';
import 'package:final_ieee/screens/category.dart';
import 'package:final_ieee/screens/cart.dart';
import 'package:final_ieee/screens/see_all.dart';
import 'package:final_ieee/screens/profile.dart';
import 'package:final_ieee/screens/notifications.dart';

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

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!controller.hasClients) return;
      controller.animateToPage(
        (currentIndex + 1) % 3,
        duration: const Duration(seconds: 1),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  Widget sectionTitle(String text, List<Widget> Function(BuildContext) items) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Text(text, style: const TextStyle(fontSize: 18, fontWeight: .bold)),
          const Spacer(),
          TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (page) => SeeAllPage(title: text, children: items(page)),
              ),
            ),
            child: const Text('See All',
                style: TextStyle(fontSize: 16, color: AppColors.primary)),
          ),
        ],
      ),
    );
  }

  Widget author(String image, String name, String job) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Image.asset(image),
          const SizedBox(height: 5),
          Text(name, style: const TextStyle(fontWeight: .bold)),
          Text(job, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [homePage(), const CategoryPage(), CartPage(), const ProfilePage()];
    return Scaffold(
      body: pages[bottomIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: bottomIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() {
          bottomIndex = index;
          if (index == 0) {
            currentIndex = 0;
          }
        }),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt_rounded), label: "Category"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget homePage() {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => showSearch(context: context, delegate: BookSearch()),
          icon: const Icon(Icons.search, size: 30),
        ),
        title: const Text("Home", style: TextStyle(fontSize: 26, fontWeight: .bold)),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const NotificationPage()),
            ),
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
                itemCount: 3,
                onPageChanged: (index) => setState(() => currentIndex = index),
                itemBuilder: (context, index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.only(left: 22),
                  decoration: BoxDecoration(
                    color: Colors.grey[500],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            SizedBox(height: 18),
                            Text("Special Offer",
                                style: TextStyle(fontSize: 18, fontWeight: .bold)),
                            SizedBox(height: 5),
                            Text("Discount 25%",
                                style: TextStyle(fontSize: 14, fontWeight: .bold)),
                          ],
                        ),
                      ),
                      Image.asset("assets/images/immage.png",
                          width: 140, height: 150, fit: BoxFit.cover),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            DotsIndicator(
              dotsCount: 3,
              position: currentIndex.toDouble(),
              decorator: DotsDecorator(
                size: const Size.square(9.0),
                activeSize: const Size(18.0, 9.0),
                activeColor: AppColors.primary,
                activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              ),
            ),
            const SizedBox(height: 20),
            sectionTitle('Top of Week', (page) => [
              for (final book in [...topBooks.take(3), ...categoryBooks])
                ListTile(
                  leading: Image.asset(book["image"]!, width: 45),
                  title: Text(book["title"]!),
                  subtitle: Text(book["price"]!),
                  onTap: () => showBookDetails(page, book),
                ),
            ]),
            SizedBox(
              height: 220,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [for (final book in topBooks) BookItem(book: book)],
              ),
            ),
            const SizedBox(height: 20),
            sectionTitle('Best Vendors', (page) => [
              for (final n in [6, 7, 8, 9])
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Center(child: Image.asset("assets/images/Frame ($n).png")),
                ),
            ]),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final n in [6, 7, 8, 9, 6, 7, 8, 9])
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Image.asset("assets/images/Frame ($n).png"),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            sectionTitle('Authors', (page) => [
              author("assets/icons/Image.png", "John Freeman", "Writer"),
              author("assets/icons/image (1).png", "Richard Perston", "Writer"),
              author("assets/icons/image (2).png", "Abraham verghese", "Novelist"),
            ]),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  author("assets/icons/Image.png", "John Freeman", "Writer"),
                  author("assets/icons/image (1).png", "Richard Perston", "Writer"),
                  author("assets/icons/image (2).png", "Abraham verghese", "Novelist"),
                  author("assets/icons/Image.png", "John Freeman", "Writer"),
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
  final Map<String, String> book;

  const BookItem({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showBookDetails(context, book),
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(left: 20),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(book["image"]!, width: 120, height: 160, fit: BoxFit.cover),
            ),
            const SizedBox(height: 8),
            Text(book["title"]!, maxLines: 1),
            const SizedBox(height: 4),
            Text(book["price"]!,
                style: const TextStyle(color: AppColors.primary, fontWeight: .bold)),
          ],
        ),
      ),
    );
  }
}

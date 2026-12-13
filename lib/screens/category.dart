import 'package:flutter/material.dart';
import 'package:final_ieee/data/books.dart';
import 'package:final_ieee/widgets/book_widgets.dart';
import 'package:final_ieee/theme/app_theme.dart';
import 'package:final_ieee/screens/notifications.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  List<String> categories = ["All", "Novels", "Self Love", "Science", "Romantic"];
  int selected = 0;

  final Map<String, String> bookCategory = {
    "The Da vinci Code": "Novels",
    "Carrie Fisher": "Self Love",
    "The Good Sister": "Romantic",
    "The Waiting": "Novels",
    "where are you": "Romantic",
    "Regular Fit Slogan": "Science",
  };

  @override
  Widget build(BuildContext context) {
    final shown = categoryBooks
        .where((book) => selected == 0 || bookCategory[book["title"]] == categories[selected])
        .toList();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => showSearch(context: context, delegate: BookSearch()),
          icon: const Icon(Icons.search, size: 30),
        ),
        title: const Text("Category", style: TextStyle(fontSize: 26, fontWeight: .bold)),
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
      body: Column(
        children: [
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 15),
            child: Row(
              children: List.generate(categories.length, (index) {
                return GestureDetector(
                  onTap: () => setState(() => selected = index),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 25),
                    child: Column(
                      children: [
                        Text(
                          categories[index],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: .bold,
                            color: index == selected ? Theme.of(context).colorScheme.onSurface : Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Container(
                          height: 2,
                          width: 20,
                          color: index == selected ? Theme.of(context).colorScheme.onSurface : Colors.transparent,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              itemCount: shown.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 220,
                crossAxisSpacing: 15,
                mainAxisSpacing: 20,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) {
                final book = shown[index];
                return GestureDetector(
                  onTap: () => showBookDetails(context, book),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.asset(book["image"]!, fit: BoxFit.cover),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: FavoriteButton(book: book),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(book["title"]!, maxLines: 1),
                      const SizedBox(height: 4),
                      Text(book["price"]!,
                          style: const TextStyle(color: AppColors.primary, fontWeight: .bold)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:final_ieee/data/books.dart';
import 'package:final_ieee/data/app_state.dart';
import 'package:final_ieee/theme/app_theme.dart';
import 'package:final_ieee/screens/cart.dart';
class FavoriteButton extends StatelessWidget {
  final Map<String, String> book;
  const FavoriteButton({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: favorites,
      builder: (context, saved, _) => IconButton(
        onPressed: () {
          final items = {...saved};
          if (!items.remove(book)) items.add(book);
          favorites.value = items;
        },
        icon: Icon(
          saved.contains(book) ? Icons.favorite : Icons.favorite_border,
          color: Colors.red,
        ),
      ),
    );
  }
}

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Favorites", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ValueListenableBuilder(
        valueListenable: favorites,
        builder: (context, saved, _) => saved.isEmpty
            ? const Center(child: Text("No favorites yet"))
            : ListView(
                children: [
                  for (final book in saved)
                    ListTile(
                      leading: Image.asset(book["image"]!, width: 45),
                      title: Text(book["title"]!,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      subtitle: Text(book["price"]!,
                          style: const TextStyle(
                              color: AppColors.primary, fontWeight: FontWeight.bold)),
                      trailing: FavoriteButton(book: book),
                      onTap: () => showBookDetails(context, book),
                    ),
                ],
              ),
      ),
    );
  }
}

void showBookDetails(BuildContext context, Map<String, String> book) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
    ),
    builder: (sheet) => SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Image.asset(book["image"]!, width: 200, height: 250, fit: BoxFit.cover),
          const SizedBox(height: 20),
          Text(book["title"]!, style: const TextStyle(fontSize: 22, fontWeight: .bold)),
          const SizedBox(height: 10),
          const Text("Discover this book and start your reading adventure.",
              textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          Text(book["price"]!,
              style: const TextStyle(fontSize: 20, color: AppColors.primary, fontWeight: .bold)),
          FavoriteButton(book: book),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                changeQuantity(book, 1);
                Navigator.pop(sheet);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${book["title"]} added to cart")),
                );
              },
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text("Add to Cart"),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(sheet),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                  child: const Text("Continue shopping", style: TextStyle(color: Colors.white)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(sheet);
                    Navigator.push(context, MaterialPageRoute(builder: (_) => CartPage()));
                  },
                  child: const Text("View cart", style: TextStyle(color: AppColors.primary)),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class BookSearch extends SearchDelegate<String?> {
  @override
  List<Widget> buildActions(BuildContext context) =>
      [IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))];

  @override
  Widget buildLeading(BuildContext context) =>
      IconButton(onPressed: () => close(context, null), icon: const Icon(Icons.arrow_back));

  @override
  Widget buildResults(BuildContext context) => buildSuggestions(context);

  @override
  Widget buildSuggestions(BuildContext context) {
    final text = query.trim().toLowerCase();
    final results = [...topBooks.take(3), ...categoryBooks]
        .where((b) => b["title"]!.toLowerCase().contains(text))
        .toList();
    if (results.isEmpty) return const Center(child: Text("No books found"));
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, i) => ListTile(
        leading: Image.asset(results[i]["image"]!, width: 45),
        title: Text(results[i]["title"]!),
        subtitle: Text(results[i]["price"]!),
        onTap: () => showBookDetails(context, results[i]),
      ),
    );
  }
}

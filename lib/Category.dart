import 'package:final_ieee/Notifications.dart';
import 'package:flutter/material.dart';

class CategoryPage extends StatefulWidget {
  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {

  List<String> categories = [
    "All",
    "Novels",
    "Self Love",
    "Science",
    "Romantic"
  ];

  List<Map<String, String>> books = [
    {
      "image": "assets/icons/Frame (10).png",
      "title": "The Da vinci Code",
      "price": "\$19.99"
    },
    {
      "image": "assets/icons/Frame (11).png",
      "title": "Carrie Fisher",
      "price": "\$27.12"
    },
    {
      "image": "assets/icons/Frame (12).png",
      "title": "The Good Sister",
      "price": "\$27.12"
    },
    {
      "image": "assets/icons/Frame (13).png",
      "title": "The Waiting",
      "price": "\$27.12"
    },
    {
      "image": "assets/icons/Frame (14).png",
      "title": "where are you",
      "price": "\$27.12"
    },
    {
      "image": "assets/icons/Frame (15).png",
      "title": "Regular Fit Slogan",
      "price": "\$20.99"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.search, size: 30),
        title: const Text(
          "Category",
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

      body: Column(
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(categories.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 25),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          categories[index],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: index == 0
                                ? Colors.black
                                : Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Container(
                          height: 2,
                          width: 20,
                          color: index == 0
                              ? Colors.black
                              : Colors.transparent,
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              itemCount: books.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 20,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 210,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: AssetImage(
                              books[index]["image"]!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      books[index]["title"]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 4),
                    Text(
                      books[index]["price"]!,
                      style: const TextStyle(
                        color: Color(0xff54408C),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
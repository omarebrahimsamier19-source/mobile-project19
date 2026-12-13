Map<String, String> _book(String image, String title, String price) =>
    {"image": image, "title": title, "price": price};

final List<Map<String, String>> categoryBooks = [
  _book("assets/icons/Frame (10).png", "The Da vinci Code", "\$19.99"),
  _book("assets/icons/Frame (11).png", "Carrie Fisher", "\$27.12"),
  _book("assets/icons/Frame (12).png", "The Good Sister", "\$27.12"),
  _book("assets/icons/Frame (13).png", "The Waiting", "\$27.12"),
  _book("assets/icons/Frame (14).png", "where are you", "\$27.12"),
  _book("assets/icons/Frame (15).png", "Regular Fit Slogan", "\$20.99"),
];

final List<Map<String, String>> topBooks = [
  _book("assets/images/Mask Group (2).png", "The Kite Runner", "\$14.99"),
  _book("assets/images/Mask Group.png", "The Kite Runner", "\$20.99"),
  _book("assets/images/Mask Group (1).png", "The Kite Runner", "\$20.99"),
  ...categoryBooks.take(3),
];


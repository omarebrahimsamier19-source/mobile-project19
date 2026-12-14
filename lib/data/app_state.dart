import 'package:flutter/foundation.dart';
final cart = ValueNotifier<Map<Map<String, String>, int>>({});
final darkMode = ValueNotifier<bool>(false);
final favorites = ValueNotifier<Set<Map<String, String>>>({});

void changeQuantity(Map<String, String> book, int amount) {
  final items = {...cart.value};
  items[book] = (items[book] ?? 0) + amount;
  if (items[book]! <= 0) items.remove(book);
  cart.value = items;
}

void removeFromCart(Map<String, String> book) {
  cart.value = {...cart.value}..remove(book);
}


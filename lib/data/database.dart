import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:final_ieee/data/app_state.dart';
import 'package:final_ieee/data/books.dart';

int? currentUserId;
String currentUserName = '';
String currentUserEmail = '';

final Future<Database> _db = _open();

Future<Database> _open() async {
  return openDatabase(
    join(await getDatabasesPath(), 'bazar.db'),
    version: 1,
    onCreate: (db, version) async {
      await db.execute('CREATE TABLE users(id INTEGER PRIMARY KEY AUTOINCREMENT, '
          'name TEXT, email TEXT UNIQUE, salt TEXT, password_hash TEXT)');
      await db.execute('CREATE TABLE cart(user_id INTEGER, image TEXT, quantity INTEGER)');
      await db.execute('CREATE TABLE favorites(user_id INTEGER, image TEXT)');
      await db.execute('CREATE TABLE orders(id INTEGER PRIMARY KEY AUTOINCREMENT, '
          'user_id INTEGER, total REAL, address TEXT, phone TEXT, date TEXT)');
    },
  );
}

String _hash(String password, String salt) =>
    sha256.convert(utf8.encode(salt + password)).toString();

Future<bool> registerUser(String name, String email, String password) async {
  final db = await _db;
  email = email.trim().toLowerCase();
  final found = await db.query('users', where: 'email = ?', whereArgs: [email]);
  if (found.isNotEmpty) return false;
  final salt = base64Url.encode(List.generate(16, (_) => Random.secure().nextInt(256)));
  await db.insert('users', {
    'name': name,
    'email': email,
    'salt': salt,
    'password_hash': _hash(password, salt),
  });
  return true;
}

Future<bool> loginUser(String email, String password) async {
  final db = await _db;
  final found = await db.query('users',
      where: 'email = ?', whereArgs: [email.trim().toLowerCase()]);
  if (found.isEmpty) return false;
  final user = found.first;
  if (_hash(password, user['salt'] as String) != user['password_hash']) return false;

  await _openSession(user);
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt('userId', currentUserId!);
  return true;
}

Future<bool> restoreSession() async {
  final prefs = await SharedPreferences.getInstance();
  final saved = prefs.getInt('userId');
  if (saved == null) return false;
  final db = await _db;
  final found = await db.query('users', where: 'id = ?', whereArgs: [saved]);
  if (found.isEmpty) return false;
  await _openSession(found.first);
  return true;
}

Future<void> logoutUser() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('userId');
  currentUserId = null;
  cart.value = {};
  favorites.value = {};
}

Future<List<Map<String, Object?>>> getOrders() async {
  final db = await _db;
  return db.query('orders',
      where: 'user_id = ?', whereArgs: [currentUserId], orderBy: 'id DESC');
}

Future<void> _openSession(Map<String, Object?> user) async {
  final db = await _db;
  final id = user['id'] as int;
  final books = {for (final b in [...categoryBooks, ...topBooks]) b['image']: b};
  final cartRows = await db.query('cart', where: 'user_id = ?', whereArgs: [id]);
  final favoriteRows = await db.query('favorites', where: 'user_id = ?', whereArgs: [id]);

  currentUserId = null;
  cart.value = {
    for (final row in cartRows)
      if (books[row['image']] != null) books[row['image']]!: row['quantity'] as int,
  };
  favorites.value = {
    for (final row in favoriteRows)
      if (books[row['image']] != null) books[row['image']]!,
  };
  currentUserId = id;
  currentUserName = user['name'] as String;
  currentUserEmail = user['email'] as String;
}

void connectDatabase() {
  if (kIsWeb) databaseFactory = databaseFactoryFfiWeb;
  cart.addListener(() async {
    final id = currentUserId;
    final items = cart.value;
    if (id == null) return;
    final db = await _db;
    await db.transaction((txn) async {
      await txn.delete('cart', where: 'user_id = ?', whereArgs: [id]);
      for (final item in items.entries) {
        await txn.insert('cart',
            {'user_id': id, 'image': item.key['image'], 'quantity': item.value});
      }
    });
  });
  favorites.addListener(() async {
    final id = currentUserId;
    final items = favorites.value;
    if (id == null) return;
    final db = await _db;
    await db.transaction((txn) async {
      await txn.delete('favorites', where: 'user_id = ?', whereArgs: [id]);
      for (final book in items) {
        await txn.insert('favorites', {'user_id': id, 'image': book['image']});
      }
    });
  });
}

Future<void> saveOrder(double total, String address, String phone) async {
  final db = await _db;
  await db.insert('orders', {
    'user_id': currentUserId,
    'total': total,
    'address': address,
    'phone': phone,
    'date': DateTime.now().toIso8601String(),
  });
}

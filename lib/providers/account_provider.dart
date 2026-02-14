import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/account.dart';

class AccountProvider extends ChangeNotifier {
  List<Account> _accounts = [];

  List<Account> get accounts => _accounts;

  Future<void> loadAccounts() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('accounts');

    if (data != null) {
      List decoded = jsonDecode(data);
      _accounts = decoded.map((e) => Account.fromJson(e)).toList();
      notifyListeners();
    }
  }

  Future<void> addAccount(Account account) async {
    _accounts.add(account);
    await saveAccounts();
    notifyListeners();
  }

  Future<void> updateAccount(int index, Account account) async {
    _accounts[index] = account;
    await saveAccounts();
    notifyListeners();
  }

  Future<void> deleteAccount(int index) async {
    _accounts.removeAt(index);
    await saveAccounts();
    notifyListeners();
  }

  Future<void> saveAccounts() async {
    final prefs = await SharedPreferences.getInstance();
    final data =
        jsonEncode(_accounts.map((e) => e.toJson()).toList());
    await prefs.setString('accounts', data);
  }
}

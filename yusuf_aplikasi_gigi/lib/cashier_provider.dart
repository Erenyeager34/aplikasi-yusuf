import 'package:flutter/material.dart';
import 'service.dart';  // Pastikan model Service ada

class CashierProvider with ChangeNotifier {
  List<Service> _services = [
    Service(name: "Pemeriksaan Gigi", price: 100000),
    Service(name: "Tambal Gigi", price: 150000),
    Service(name: "Pembersihan Gigi", price: 120000),
  ];

  List<Service> get services => _services;

  List<Service> _transactions = [];
  List<Service> get transactions => _transactions;

  void addTransaction(Service service) {
    _transactions.add(service);
    notifyListeners();  // Memberitahukan widget untuk update
  }

  double calculateTotal() {
    double total = 0;
    for (var transaction in _transactions) {
      total += transaction.price;
    }
    return total;
  }
}

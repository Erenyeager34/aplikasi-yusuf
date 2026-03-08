import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'splash_screen.dart';  // Mengimpor SplashScreen
import 'cashier_provider.dart'; // Mengimpor CashierProvider untuk bisa dipakai di seluruh aplikasi

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CashierProvider(),  // Menyediakan CashierProvider
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),  // SplashScreen sebagai halaman pertama
      ),
    );
  }
}

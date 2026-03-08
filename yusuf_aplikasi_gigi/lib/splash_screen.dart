import 'package:flutter/material.dart';
import 'dart:async';
import 'home_screen.dart';  // Pastikan Anda mengimpor HomeScreen di sini

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Mengatur kontrol animasi
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    // Menambahkan animasi fade-in untuk logo dan teks
    Timer(Duration(seconds: 1), () {
      setState(() {
        _opacity = 1.0;
      });
    });
    
    // Delay 10 detik untuk splashscreen sebelum pindah ke HomeScreen
    Timer(Duration(seconds: 10), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),  // Pindah ke HomeScreen
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Animasi logo dengan fade-in
            AnimatedOpacity(
              opacity: _opacity,
              duration: Duration(seconds: 2),
              child: Image.asset(
                'images/eduversee.jpg', // Pastikan logo ada di folder assets
                width: 150,
                height: 150,
              ),
            ),
            SizedBox(height: 20),
            // Animasi teks dengan fade-in
            AnimatedOpacity(
              opacity: _opacity,
              duration: Duration(seconds: 2),
              child: Text(
                'Nama Klinik Dokter Gigi',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ),
            SizedBox(height: 20),
            // Indikator loading dengan animasi rotasi
            AnimatedContainer(
              duration: Duration(seconds: 2),
              curve: Curves.easeInOut,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

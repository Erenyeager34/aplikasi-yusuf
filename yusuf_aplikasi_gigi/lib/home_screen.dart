import 'package:flutter/material.dart';
import 'package:provider/provider.dart';  // Provider untuk state management
import 'cashier_provider.dart';  // Pastikan CashierProvider diimpor dengan benar

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;  // Menyimpan index untuk navigasi Bottom Navigation

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Aplikasi Kasir Dokter Gigi"),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: Icon(Icons.exit_to_app),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text("Keluar Aplikasi"),
                  content: Text("Apakah Anda yakin ingin keluar?"),
                  actions: [
                    TextButton(
                      child: Text("Batal"),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    TextButton(
                      child: Text("Keluar"),
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pop(context);  // Keluar dari aplikasi
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: _selectedIndex == 0 ? _buildLayananPage() : _buildTransaksiPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Layanan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt),
            label: 'Transaksi',
          ),
        ],
      ),
    );
  }

  // Halaman Daftar Layanan
  Widget _buildLayananPage() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Daftar Layanan",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Expanded(
            child: Consumer<CashierProvider>(  // Menggunakan Consumer untuk mendengarkan perubahan dari CashierProvider
              builder: (context, cashier, _) => ListView.builder(
                itemCount: cashier.services.length,
                itemBuilder: (context, index) {
                  final service = cashier.services[index];
                  return Card(
                    elevation: 5,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(12),
                      title: Text(
                        service.name,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("Harga: Rp. ${service.price}"),
                      trailing: IconButton(
                        icon: Icon(Icons.add, color: Colors.blueAccent),
                        onPressed: () {
                          cashier.addTransaction(service);  // Menambahkan transaksi ketika ikon ditap
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Halaman Transaksi
  Widget _buildTransaksiPage() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Transaksi",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Expanded(
            child: Consumer<CashierProvider>(  // Menggunakan Consumer untuk mendengarkan perubahan dari CashierProvider
              builder: (context, cashier, _) => ListView.builder(
                itemCount: cashier.transactions.length,
                itemBuilder: (context, index) {
                  final transaction = cashier.transactions[index];
                  return Card(
                    elevation: 5,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(12),
                      title: Text(transaction.name),
                      trailing: Text("Rp. ${transaction.price}"),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              double total = context.read<CashierProvider>().calculateTotal();
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text("Total Pembayaran"),
                  content: Text("Total: Rp. $total"),
                  actions: [
                    TextButton(
                      child: Text("Tutup"),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              );
            },
            child: Text(
              "Hitung Total Pembayaran",
              style: TextStyle(fontSize: 16),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

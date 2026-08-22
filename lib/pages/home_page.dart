// ignore_for_file: avoid_print 
import 'dart:math'; 
import 'package:flutter/material.dart'; 
import '../models/transaction.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../database/database_helper.dart';
import 'package:intl/intl.dart';
import 'transaction_list_page.dart';
import 'transaction_form_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget { 
  const HomePage({super.key}); 
  @override 
  State<HomePage> createState() => _HomePageState(); 
} 

class _HomePageState extends State<HomePage> { 
  final String title = 'Money Notes'; 
  
  Map<String, String> profileMhs = { 
    'nama': 'Fahruri Anafi', 
    'nim': '202311420003', 
    'kelas': 'Praktikum Mobile Device Programming', 
  }; 
  
  List<Transaction> _recentTransactions = [];

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
    _loadRecentTransactions();
  }

  Future<void> _loadUserProfile() async {
    final UserModel? user = await AuthService().getUser();
    if (user != null) {
      setState(() {
        profileMhs = {
          'nama': user.name,
          'nim': user.username,
          'email': user.email,
          'kelas': 'Praktikum Mobile Device Programming',
        };
      });
    }
  }

  Future<void> _loadRecentTransactions() async {
    final transactions = await DatabaseHelper.instance.getRecentTransactions();
    setState(() {
      _recentTransactions = transactions;
    });
  }

  Future<void> tampilkanDaftarTransaksi() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TransactionListPage()),
    );
    _loadRecentTransactions();
  }

  Future<void> tambahTransaksi() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TransactionFormPage()),
    );
    _loadRecentTransactions();
  }

  @override 
  Widget build(BuildContext context) { 
    final List<Transaction> daftarTransaksi = DummyData.list; 
    return Scaffold( 
      backgroundColor: const Color(0xFFF5F7FA), 
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Keluar',
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Keluar'),
                  content: const Text(
                    'Apakah Anda yakin ingin keluar dari aplikasi?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Batal'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text(
                        'Keluar',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
              if (confirm == true) {
                await AuthService().logout();
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                    (route) => false,
                  );
                }
              }
            },
          ),
        ],
      ), 
      body: SingleChildScrollView( 
        child: Column( 
          crossAxisAlignment: CrossAxisAlignment.stretch, 
          children: [ 
            Container( 
              width: double.infinity, 
              decoration: const BoxDecoration( 
                color: Color(0xFF1565C0), 
                borderRadius: BorderRadius.only( 
                  bottomLeft: Radius.circular(30), 
                  bottomRight: Radius.circular(30), 
                ), 
              ),
              child: Padding( 
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 25),  
                child: Column( 
                  children: [ 
                    Row( 
                      children: [ 
                        Container( 
                          width: 65, height: 65, 
                          decoration: BoxDecoration( 
                            shape: BoxShape.circle, 
                            border: Border.all(color: Colors.white, width: 2.5), 
                            color: Colors.white.withAlpha(50), 
                          ), 
                          child: const Icon(Icons.person, color: Colors.white, size: 32), 
                        ), 
                        const SizedBox(width: 16), 
                        Expanded( 
                          child: Column( 
                            crossAxisAlignment: CrossAxisAlignment.start, 
                            children: [ 
                              Text( 
                                profileMhs['nama'] ?? '-', 
                                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold), 
                              ), 
                              const SizedBox(height: 4), 
                              Text( 
                                'NIM: ${profileMhs['nim']}', 
                                style: TextStyle(color: Colors.white.withAlpha(200), fontSize: 14), 
                              ), 
                              const SizedBox(height: 2), 
                              Text( 
                                profileMhs['kelas'] ?? '-', 
                                style: TextStyle(color: Colors.white.withAlpha(180), fontSize: 12), 
                              ), 
                            ], 
                          ), 
                        ), 
                      ], 
                    ), 
                  ], 
                ), 
              ), 
            ), 
            Padding( 
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),  
              child: Column( 
                crossAxisAlignment: CrossAxisAlignment.start, 
                children: [
                  const Text( 
                    'Akses Cepat', 
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)), 
                  ), 
                  const SizedBox(height: 16), 
                  Container( 
                    decoration: BoxDecoration( 
                      color: Colors.white, 
                      borderRadius: BorderRadius.circular(16), 
                      boxShadow: [ 
                        BoxShadow(color: Colors.black.withAlpha(12), blurRadius: 10, offset: const Offset(0, 4)), 
                      ], 
                    ), 
                    child: Material( 
                      color: Colors.transparent, 
                      child: InkWell( 
                        borderRadius: BorderRadius.circular(16), 
                        onTap: () { tampilkanDaftarTransaksi(); }, 
                        child: Padding( 
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), 
                          child: Row( 
                            children: [ 
                              Container( 
                                width: 44, height: 44, 
                                decoration: BoxDecoration( 
                                  color: const Color(0xFF1565C0).withAlpha(38), 
                                  shape: BoxShape.circle, 
                                ), 
                                child: const Icon(Icons.receipt_long_outlined, color: Color(0xFF1565C0), size: 24), 
                              ), 
                              const SizedBox(width: 14), 
                              const Expanded( 
                                child: Column( 
                                  crossAxisAlignment: CrossAxisAlignment.start, 
                                  children: [ 
                                    Text('Lihat Transaksi', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF263238))),
                                    SizedBox(height: 2), 
                                    Text('History Transaksi', style: TextStyle(fontSize: 12, color: Colors.grey)), 
                                  ], 
                                ), 
                              ), 
                              Icon(Icons.chevron_right, color: Colors.grey[400]), 
                            ], 
                          ), 
                        ), 
                      ), 
                    ), 
                  ), 
                  const SizedBox(height: 24),
                  const Text(
                    '5 Transaksi Terakhir',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
                  ),
                  const SizedBox(height: 12),
                  _recentTransactions.isEmpty
                      ? const Center(child: Padding(padding: EdgeInsets.all(20), child: Text('Belum ada transaksi', style: TextStyle(color: Colors.grey))))
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _recentTransactions.length,
                          itemBuilder: (context, index) {
                            final trx = _recentTransactions[index];
                            final formatUang = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
                            final formatTanggal = DateFormat('dd MMM yyyy', 'id_ID');
                            final isPemasukan = trx.jenis == 'pemasukan';
                            return Card(
                              elevation: 2,
                              margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: isPemasukan ? Colors.green.shade100 : Colors.red.shade100,
                                  child: Icon(
                                    isPemasukan ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                                    color: isPemasukan ? Colors.green.shade700 : Colors.red.shade700,
                                  ),
                                ),
                                title: Text(trx.keterangan ?? 'Tanpa Keterangan', style: const TextStyle(fontWeight: FontWeight.bold)),
                                subtitle: Text(formatTanggal.format(trx.tanggal)),
                                trailing: Text(
                                  '${isPemasukan ? '+' : '-'} ${formatUang.format(trx.nominal)}',
                                  style: TextStyle(color: isPemasukan ? Colors.green.shade700 : Colors.red.shade700, fontWeight: FontWeight.bold),
                                ),
                              ),
                            );
                          },
                        ),
                  const SizedBox(height: 28), 
                ], 
              ), 
            ), 
          ], 
        ), 
      ), 
      floatingActionButton: FloatingActionButton( 
        onPressed: () { tambahTransaksi(); }, 
        backgroundColor: const Color(0xFF1565C0), 
        child: const Icon(Icons.add, color: Colors.white, size: 28), 
      ), 
    ); 
  } 
}
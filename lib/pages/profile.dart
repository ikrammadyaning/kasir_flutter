import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {

  // Data yang diterima dari halaman Login
  final String namaKasir;
  final String kodeKasir;

  const ProfilePage({
    super.key,
    required this.namaKasir,
    required this.kodeKasir,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F2),

      appBar: AppBar(
        title: const Text('Halaman Utama Kasir'),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,

        leading: IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Container(
            width: 400,
            padding: const EdgeInsets.all(25),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 80,
                ),

                const SizedBox(height: 20),

                const Text(
                  'Login Berhasil!',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Selamat datang,',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 10),

                // Menampilkan Nama Kasir
                Text(
                  namaKasir,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),

                const SizedBox(height: 12),

                // Menampilkan Kode Kasir
                Text(
                  'Kode Kasir: $kodeKasir',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Anda berhasil masuk ke halaman utama kasir.',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),

                // TOMBOL LOGOUT
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    icon: const Icon(Icons.logout),

                    label: const Text('LOGOUT'),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

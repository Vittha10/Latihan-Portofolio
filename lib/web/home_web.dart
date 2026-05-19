import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_port_folio/component.dart';

class HomeWeb extends StatefulWidget {
  const HomeWeb({super.key});

  @override
  State<HomeWeb> createState() => _HomeWebState();
}

class _HomeWebState extends State<HomeWeb> {
  @override
  Widget build(BuildContext context) {
    // Kita ambil data lebar layar browser saat ini
    double lebarLayar = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey[200],
      drawer: const Drawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.0,
        title: NavBar(),
        iconTheme: const IconThemeData(size: 15, color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 1000,
            ), // Membatasi lebar maksimal agar tetap rapi di layar super lebar
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // === 1. BAGIAN ATAS: MENGGUNAKAN WRAP AGAR OTOMATIS TURUN KALAU LAYAR DIKECILKAN ===
                Wrap(
                  spacing: 30, // Jarak horizontal antar komponen
                  runSpacing:
                      20, // Jarak vertikal otomatis jika komponen turun di bawahnya
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const CircleAvatar(
                      radius: 72,
                      backgroundColor: Colors.black,
                      child: CircleAvatar(
                        radius: 70,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage("assets/wolverine.jpg"),
                      ),
                    ),

                    // Ukuran font judul akan mengecil otomatis jika layar lebih kecil dari 600px
                    Text(
                      "Biodata Vita",
                      style: GoogleFonts.bonaNova(
                        fontSize: lebarLayar < 600 ? 40 : 60,
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // === 2. BAGIAN BAWAH: KOTAK TEKS PERKENALAN RESPONSIF ===
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: Colors.teal,
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                  child: Text(
                    "Perkenalkan, Saya Vita Mahasiswa STI. Saat ini saya sedang menempuh pendidikan di Institut Teknologi dan Bisnis Sabda Setia Pontianak dan sudah bersemester 6. Saat ini saya sedang belajar matakuliah Pengembangan Aplikasi Lintas Platform. Sekian Biodata saya Terima Kasih",
                    style: GoogleFonts.vastShadow(
                      // Ukuran tulisan ikut mengecil dari 22 ke 16 agar pas di layar HP
                      fontSize: lebarLayar < 600 ? 16 : 22,
                      height: 1.6,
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

import 'package:flutter/material.dart';
import 'package:pos_kasir/core/widgets/custom_bottom_nav.dart';
import '../widgets/kasir_search_bar.dart';
import '../widgets/category_chips.dart';
import '../widgets/product_card.dart';

class KasirScreen extends StatefulWidget {
  const KasirScreen({super.key});

  @override
  State<KasirScreen> createState() => _KasirScreenState();
}

class _KasirScreenState extends State<KasirScreen> {
  // State untuk Bottom Navbar aktif
  int _selectedIndex = 0;

  // State untuk Kategori aktif
  int _selectedCategoryIndex = 0;

  // Daftar Kategori Filter
  final List<String> categories = [
    'Semua',
    'Lampu',
    'ATK',
    'ART',
    'Digital',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F5), // Latar krem lembut sesuai desain
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),

            // 1. HEADER JUDUL (Kasir Cahaya Mulya)
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                children: [
                  TextSpan(
                    text: 'Kasir ',
                    style: TextStyle(color: Color(0xFF333333)),
                  ),
                  TextSpan(
                    text: 'Cahaya Mulya',
                    style: TextStyle(color: Color(0xFFFF8533)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 2. SEARCH BAR WIDGET
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: KasirSearchBar(),
            ),

            const SizedBox(height: 16),

            // 3. CATEGORY CHIPS WIDGET
            CategoryChips(
              categories: categories,
              selectedIndex: _selectedCategoryIndex,
              onSelected: (index) {
                setState(() {
                  _selectedCategoryIndex = index;
                });
              },
            ),

            const SizedBox(height: 16),

            // 4. GRID DAFTAR PRODUK (2 KOLOM)
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                ),
                itemCount: 8, // Jumlah dummy untuk testing tampilan UI
                itemBuilder: (context, index) {
                  return ProductCard(
                    namaBarang: 'Nama Barang',
                    harga: 12000,
                    jumlah: 1,
                    onAdd: () {
                      // Logika tambah kuantitas di keranjang
                    },
                    onRemove: () {
                      // Logika kurang kuantitas di keranjang
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // 5. CUSTOM BOTTOM NAVBAR WIDGET
      bottomNavigationBar: CustomBottomNav(
        selectedIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
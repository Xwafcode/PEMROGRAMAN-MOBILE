import 'package:flutter/material.dart';

// Halaman utama untuk menampilkan katalog produk.
// Menggunakan StatefulWidget agar dapat menyimpan state item mana yang sedang dipilih.
class ProductCatalogPage extends StatefulWidget {
  const ProductCatalogPage({super.key});

  @override
  State<ProductCatalogPage> createState() => _ProductCatalogPageState();
}

class _ProductCatalogPageState extends State<ProductCatalogPage> {
  // Variabel untuk melacak item mana yang sedang dipilih/ditekan.
  int? _selectedItemIndex;

  // Daftar data dummy untuk produk.
  final List<int> _productData = List.generate(20, (index) => index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Produk'),
      ),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          int crossAxisCount;
          if (constraints.maxWidth > 900) {
            crossAxisCount = 4; // Layar besar (Desktop)
          } else if (constraints.maxWidth > 600) {
            crossAxisCount = 3; // Layar menengah (Tablet)
          } else {
            crossAxisCount = 2; // Layar kecil (Ponsel)
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12.0),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 12.0,
              mainAxisSpacing: 12.0,
              childAspectRatio: 1.0,
            ),
            itemCount: _productData.length,
            itemBuilder: (context, index) {
              final bool isSelected = _selectedItemIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      _selectedItemIndex = null;
                    } else {
                      _selectedItemIndex = index;
                    }
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.indigo[400] : Colors.indigo[100],
                    borderRadius: BorderRadius.circular(isSelected ? 20 : 12), // <-- Pastikan ada koma
                    border: Border.all(
                      color: isSelected ? Colors.indigo : Colors.transparent,
                      width: 2,
                    ), // <-- Pastikan ada koma
                    boxShadow: [
                      if (isSelected)
                        BoxShadow(
                          color: Colors.indigo.withAlpha(128),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                    ],
                  ), // <-- Pastikan ada koma
                  transform: isSelected ? (Matrix4.identity()..scale(1.05)) : Matrix4.identity(),
                  transformAlignment: Alignment.center,
                  child: Center(
                    child: Text(
                      'Produk ${index + 1}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
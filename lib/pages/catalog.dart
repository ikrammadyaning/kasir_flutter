import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cart.dart';
import '../providers/cart_provider.dart';

class Product {
  const Product(
    this.name,
    this.category,
    this.price,
    this.icon,
    this.color,
    this.imageAsset,
  );

  final String name;
  final String category;
  final int price;
  final IconData icon;
  final Color color;
  final String imageAsset;
}

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key, this.operatorName = 'Kasir'});

  final String operatorName;

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  static const _blue = Color(0xFF3156D8);
  final TextEditingController _search = TextEditingController();
  String _category = 'Semua';

  static const _categories = ['Semua', 'Makanan', 'Minuman', 'Lainnya'];
  static const _products = [
    Product(
      'Kopi Susu Aren',
      'Minuman',
      22000,
      Icons.coffee,
      Color(0xFFF0EAF9),
      'assets/products/kopi_susu_aren.png',
    ),
    Product(
      'Matcha Latte',
      'Minuman',
      26000,
      Icons.local_cafe,
      Color(0xFFE6F3E9),
      'assets/products/matcha_latte.png',
    ),
    Product(
      'Cinnamon Roll',
      'Makanan',
      18000,
      Icons.bakery_dining,
      Color(0xFFFFF0DB),
      'assets/products/cinnamon_roll.png',
    ),
    Product(
      'Nasi Goreng Kampung',
      'Makanan',
      28000,
      Icons.rice_bowl,
      Color(0xFFFFEADB),
      'assets/products/nasi_goreng_kampung.png',
    ),
    Product(
      'Es Teh Lemon',
      'Minuman',
      15000,
      Icons.local_drink,
      Color(0xFFFFF4CE),
      'assets/products/es_teh_lemon.png',
    ),
    Product(
      'Donat Cokelat',
      'Makanan',
      12000,
      Icons.donut_small,
      Color(0xFFF8E5E5),
      'assets/products/donat_cokelat.png',
    ),
  ];

  String _rupiah(int value) =>
      'Rp ${value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.')}';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = _products.where((product) {
      final matchesCategory =
          _category == 'Semua' || product.category == _category;
      final matchesSearch = product.name.toLowerCase().contains(
        _search.text.toLowerCase(),
      );
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
              decoration: const BoxDecoration(
                color: _blue,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Kasir',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Selamat pagi, ${widget.operatorName} · Shift pagi',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: .8),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Consumer<CartProvider>(
                        builder: (context, cart, _) => IconButton.filledTonal(
                          tooltip: 'Buka keranjang',
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.white.withValues(
                              alpha: .15,
                            ),
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CartPage(cart: cart),
                            ),
                          ),
                          icon: Badge(
                            label: Text('${cart.itemCount}'),
                            isLabelVisible: cart.itemCount > 0,
                            child: const Icon(Icons.shopping_bag_outlined),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _search,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Cari produk...',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF9298A8),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 58,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 9,
                ),
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final selected = category == _category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    onSelected: (_) => setState(() => _category = category),
                    selectedColor: _blue,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : const Color(0xFF555B6C),
                      fontWeight: FontWeight.w600,
                    ),
                    side: BorderSide.none,
                    showCheckmark: false,
                  );
                },
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 2, 16, 12),
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: .82,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE9EBF2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: product.color,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                product.imageAsset,
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(product.icon, size: 42, color: _blue),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                _rupiah(product.price),
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 30,
                              height: 30,
                              child: FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: const Color(0xFFF28348),
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                ),
                                onPressed: () {
                                  context.read<CartProvider>().addToCart(
                                    product,
                                  );
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        '${product.name} ditambahkan ke keranjang',
                                      ),
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                },
                                child: const Icon(Icons.add, size: 19),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Consumer<CartProvider>(
              builder: (context, cart, _) => Container(
                margin: const EdgeInsets.fromLTRB(14, 0, 14, 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x140D1735),
                      blurRadius: 12,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFEFE7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.shopping_bag_outlined,
                        color: Color(0xFFF28348),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${cart.itemCount} item',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF777D8D),
                            ),
                          ),
                          Text(
                            _rupiah(cart.totalPrice),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: cart.itemCount == 0
                          ? null
                          : () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CartPage(cart: cart),
                              ),
                            ),
                      icon: const Icon(Icons.arrow_forward, size: 16),
                      label: const Text('Lihat Keranjang'),
                      style: FilledButton.styleFrom(
                        backgroundColor: _blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: 58,
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFE9EBF2))),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _NavItem(
                    icon: Icons.storefront,
                    label: 'Kasir',
                    selected: true,
                  ),
                  _NavItem(icon: Icons.history, label: 'Riwayat'),
                  _NavItem(icon: Icons.person_outline, label: 'Profil'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    this.selected = false,
  });
  final IconData icon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        icon,
        size: 20,
        color: selected ? const Color(0xFF3156D8) : const Color(0xFF9298A8),
      ),
      const SizedBox(height: 2),
      Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: selected ? const Color(0xFF3156D8) : const Color(0xFF9298A8),
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    ],
  );
}

import 'package:flutter/material.dart';

import 'catalog.dart';

class CartController extends ChangeNotifier {
  final Map<Product, int> _items = {};

  Map<Product, int> get items => Map.unmodifiable(_items);
  int get itemCount => _items.values.fold(0, (sum, count) => sum + count);
  int get total => _items.entries.fold(
    0,
    (sum, entry) => sum + entry.key.price * entry.value,
  );

  void add(Product product) {
    _items.update(product, (count) => count + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void remove(Product product) {
    final count = _items[product];
    if (count == null) return;
    if (count <= 1) {
      _items.remove(product);
    } else {
      _items[product] = count - 1;
    }
    notifyListeners();
  }
}

class CartPage extends StatefulWidget {
  const CartPage({super.key, required this.cart});

  final CartController cart;

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  static const _blue = Color(0xFF3156D8);
  bool _discountApplied = true;

  String _rupiah(int value) =>
      'Rp ${value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.')}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: widget.cart,
          builder: (context, _) {
            final cart = widget.cart;
            final entries = cart.items.entries.toList();
            final discount = _discountApplied && cart.total > 0
                ? (cart.total < 10000 ? cart.total : 10000)
                : 0;
            final tax = ((cart.total - discount).clamp(0, cart.total) * .1)
                .round();
            final grandTotal = cart.total - discount + tax;

            return Column(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
                  decoration: const BoxDecoration(
                    color: _blue,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(28),
                    ),
                  ),
                  child: Row(
                    children: [
                      IconButton.filledTonal(
                        onPressed: () => Navigator.pop(context),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: .15),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.arrow_back),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Daftar Pesanan',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Meja 04 · Dine In',
                              style: TextStyle(
                                color: Color(0xFFDCE4FF),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        tooltip: 'Catatan pesanan',
                        onPressed: () => ScaffoldMessenger.of(context)
                            .showSnackBar(
                              const SnackBar(content: Text('Catatan pesanan')),
                            ),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: .15),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.more_horiz),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 8),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Pesanan',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: cart.total == 0
                            ? null
                            : () => setState(
                                () => _discountApplied = !_discountApplied,
                              ),
                        icon: Icon(
                          _discountApplied ? Icons.check_circle : Icons.add,
                          size: 16,
                        ),
                        label: Text(
                          _discountApplied ? 'Diskon aktif' : 'Diskon',
                        ),
                        style: TextButton.styleFrom(
                          foregroundColor: _blue,
                          backgroundColor: const Color(0xFFE9EDFF),
                          visualDensity: VisualDensity.compact,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: entries.isEmpty
                      ? const Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.shopping_basket_outlined,
                                size: 56,
                                color: Color(0xFFB6BDCE),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Keranjang masih kosong',
                                style: TextStyle(color: Color(0xFF777D8D)),
                              ),
                            ],
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                          itemCount: entries.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final product = entries[index].key;
                            final count = entries[index].value;
                            return Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(17),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 54,
                                    height: 54,
                                    decoration: BoxDecoration(
                                      color: product.color,
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(13),
                                      child: Image.asset(
                                        product.imageAsset,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                Icon(
                                                  product.icon,
                                                  color: _blue,
                                                  size: 28,
                                                ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 11),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${_rupiah(product.price)} / item',
                                          style: const TextStyle(
                                            color: Color(0xFF747B8B),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    _rupiah(product.price * count),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(width: 7),
                                  _QuantityButton(
                                    icon: Icons.remove,
                                    onTap: () => cart.remove(product),
                                  ),
                                  SizedBox(
                                    width: 24,
                                    child: Text(
                                      '$count',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  _QuantityButton(
                                    icon: Icons.add,
                                    filled: true,
                                    onTap: () => cart.add(product),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x100D1735),
                        blurRadius: 12,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _SummaryRow(
                        label: 'Subtotal',
                        value: _rupiah(cart.total),
                      ),
                      const SizedBox(height: 7),
                      _SummaryRow(
                        label: 'Diskon',
                        value: '-${_rupiah(discount)}',
                        valueColor: const Color(0xFFF28348),
                      ),
                      const SizedBox(height: 7),
                      _SummaryRow(label: 'Pajak (10%)', value: _rupiah(tax)),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 11),
                        child: Divider(height: 1),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 13,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECEEFF),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total pembayaran',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF555D75),
                              ),
                            ),
                            Text(
                              _rupiah(grandTotal),
                              style: const TextStyle(
                                color: _blue,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFF555B6C),
                                side: const BorderSide(
                                  color: Color(0xFFE5E7EF),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                              ),
                              child: const Text('Batalkan'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: cart.itemCount == 0
                                  ? null
                                  : () => ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Pesanan disimpan sebagai draft',
                                            ),
                                          ),
                                        ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: _blue,
                                side: const BorderSide(
                                  color: Color(0xFFDDE3FF),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                              ),
                              child: const Text('Draft'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: cart.itemCount == 0
                              ? null
                              : () => ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                      const SnackBar(
                                        content: Text('Pesanan siap diproses'),
                                      ),
                                    ),
                          icon: const Icon(Icons.arrow_forward, size: 18),
                          label: const Text('Lanjutkan'),
                          style: FilledButton.styleFrom(
                            backgroundColor: _blue,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
  });
  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: const TextStyle(color: Color(0xFF777D8D), fontSize: 13),
      ),
      Text(
        value,
        style: TextStyle(
          color: valueColor,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({
    required this.icon,
    required this.onTap,
    this.filled = false,
  });
  final IconData icon;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 26,
    height: 26,
    child: IconButton(
      onPressed: onTap,
      padding: EdgeInsets.zero,
      iconSize: 17,
      style: IconButton.styleFrom(
        foregroundColor: filled ? Colors.white : const Color(0xFF777D8D),
        backgroundColor: filled
            ? const Color(0xFFF28348)
            : const Color(0xFFF0F1F5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      icon: Icon(icon),
    ),
  );
}

class CartItem {
  const CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,
  });

  final String id;
  final String title;
  final int price;
  final int quantity;

  CartItem copyWith({int? quantity}) => CartItem(
    id: id,
    title: title,
    price: price,
    quantity: quantity ?? this.quantity,
  );
}

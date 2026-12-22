class Product {
  const Product({this.id, required this.name, required this.price});

  final int? id;
  final String name;
  final int price;

  Map<String, Object?> toMap() => {'id': id, 'name': name, 'price': price};

  factory Product.fromMap(Map<String, Object?> map) => Product(
    id: map['id'] as int?,
    name: map['name'] as String,
    price: map['price'] as int,
  );
}

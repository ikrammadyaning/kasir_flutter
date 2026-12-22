class TransactionModel {
  const TransactionModel({this.id, required this.total, required this.date});

  final int? id;
  final int total;
  final String date;

  Map<String, Object?> toMap() => {'id': id, 'total': total, 'date': date};

  factory TransactionModel.fromMap(Map<String, Object?> map) =>
      TransactionModel(
        id: map['id'] as int?,
        total: map['total'] as int,
        date: map['date'] as String,
      );
}

class Medicine {
  final String id;
  final String name;
  final String manufacturer;
  final String barcode;
  final String category;
  final double price;
  final int stock;
  final int minStock;
  final List<Batch> batches;

  Medicine({
    required this.id,
    required this.name,
    required this.manufacturer,
    required this.barcode,
    required this.category,
    required this.price,
    required this.stock,
    required this.minStock,
    required this.batches,
  });
}

class Batch {
  final String id;
  final String number;
  final int quantity;
  final DateTime expiryDate;
  final String supplier;
  final double purchasePrice;
  final DateTime entryDate;

  Batch({
    required this.id,
    required this.number,
    required this.quantity,
    required this.expiryDate,
    required this.supplier,
    required this.purchasePrice,
    required this.entryDate,
  });
}

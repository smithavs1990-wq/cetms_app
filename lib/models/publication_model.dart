// models/publication_model.dart
// Ensure these models are properly defined

class Publication {
  final String id;
  final String name;
  final double mrp;
  final int availableStock;
  final String? isbnNo;
  final String? publisher;

  Publication({
    required this.id,
    required this.name,
    required this.mrp,
    required this.availableStock,
    this.isbnNo,
    this.publisher,
  });

  factory Publication.fromJson(Map<String, dynamic> json) {
    // Extract stock count from the stock array
    int stockCount = 0;
    if (json['stock'] != null && json['stock'] is List && (json['stock'] as List).isNotEmpty) {
      stockCount = json['stock'][0]['item_count'] ?? 0;
    }

    return Publication(
      id: json['id'].toString(),
      name: json['publication_name'] ?? '',
      mrp: (json['mrp'] is int)
          ? (json['mrp'] as int).toDouble()
          : (json['mrp'] as num?)?.toDouble() ?? 0.0,
      availableStock: stockCount,
      isbnNo: json['isbn_no'],
      publisher: json['publisher'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'publication_name': name,
      'mrp': mrp,
      'availableStock': availableStock,
      'isbn_no': isbnNo,
      'publisher': publisher,
    };
  }

  @override
  String toString() {
    return 'Publication(id: $id, name: $name, mrp: $mrp, stock: $availableStock)';
  }
}

class PublicationItem {
  String id;
  String name;
  double mrp;
  int copies;
  int availableStock;

  PublicationItem({
    required this.id,
    required this.name,
    required this.mrp,
    required this.copies,
    this.availableStock = 0,
  });

  // Calculate total price based on MRP and copies
  double get totalPrice => mrp * copies;

  PublicationItem copyWith({
    String? id,
    String? name,
    double? mrp,
    int? copies,
    int? availableStock,
  }) {
    return PublicationItem(
      id: id ?? this.id,
      name: name ?? this.name,
      mrp: mrp ?? this.mrp,
      copies: copies ?? this.copies,
      availableStock: availableStock ?? this.availableStock,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'mrp': mrp,
      'copies': copies,
      'total_price': totalPrice,
      'available_stock': availableStock,
    };
  }

  @override
  String toString() {
    return 'PublicationItem(id: $id, name: $name, mrp: $mrp, copies: $copies, total: $totalPrice)';
  }
}
// publication_bill_model.dart
// Separate from publication_model.dart to avoid conflicts

class PublicationBillData {
  final String billNumber;
  final String hash;
  final String qrCodeData;
  final String displaySign;
  final bool printRequired;
  final DateTime generatedDate;
  final String customerName;
  final String mobile;
  final String email;
  final String address;
  final List<BillItemData> items; // Changed from PublicationItem to BillItemData
  final double subtotal;
  final double cgst;
  final double sgst;
  final double grandTotal;
  final String paymentMethod;
  final String? paymentReference;

  PublicationBillData({
    required this.billNumber,
    required this.hash,
    required this.qrCodeData,
    required this.displaySign,
    required this.printRequired,
    required this.generatedDate,
    required this.customerName,
    required this.mobile,
    required this.email,
    required this.address,
    required this.items,
    required this.subtotal,
    required this.cgst,
    required this.sgst,
    required this.grandTotal,
    required this.paymentMethod,
    this.paymentReference,
  });

  factory PublicationBillData.fromJson(Map<String, dynamic> json) {
    // Parse items list
    List<BillItemData> itemsList = [];
    if (json['items'] != null && json['items'] is List) {
      itemsList = (json['items'] as List)
          .map((item) => BillItemData(
        name: item['name']?.toString() ?? '',
        copies: int.tryParse(item['copies']?.toString() ?? '0') ?? 0,
        rate: double.tryParse(item['rate']?.toString() ?? '0.0') ?? 0.0,
        amount: double.tryParse(item['amount']?.toString() ?? '0.0') ?? 0.0,
      ))
          .toList();
    }

    return PublicationBillData(
      billNumber: json['ticket_number']?.toString() ??
          json['bill_number']?.toString() ?? '',
      hash: json['hash']?.toString() ?? '',
      qrCodeData: json['hash']?.toString() ?? '',
      displaySign: json['ticket_number']?.toString() ??
          json['bill_number']?.toString() ?? '',
      printRequired: json['print_required'] == true ||
          json['print_required']?.toString().toLowerCase() == 'true',
      generatedDate: DateTime.now(),
      customerName: json['customer_name']?.toString() ?? '',
      mobile: json['mobile']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      address: json['address']?.toString() ?? '',
      items: itemsList,
      subtotal: double.tryParse(json['subtotal']?.toString() ?? '0.0') ?? 0.0,
      cgst: double.tryParse(json['cgst']?.toString() ?? '0.0') ?? 0.0,
      sgst: double.tryParse(json['sgst']?.toString() ?? '0.0') ?? 0.0,
      grandTotal: double.tryParse(json['grand_total']?.toString() ?? '0.0') ?? 0.0,
      paymentMethod: json['payment_method']?.toString() ?? 'Cash',
      paymentReference: json['payment_reference']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bill_number': billNumber,
      'hash': hash,
      'print_required': printRequired,
      'customer_name': customerName,
      'mobile': mobile,
      'email': email,
      'address': address,
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'cgst': cgst,
      'sgst': sgst,
      'grand_total': grandTotal,
      'payment_method': paymentMethod,
      'payment_reference': paymentReference,
    };
  }
}

// Renamed to BillItemData to avoid conflict with PublicationItem from publication_model.dart
class BillItemData {
  final String name;
  final int copies;
  final double rate;
  final double amount;

  BillItemData({
    required this.name,
    required this.copies,
    required this.rate,
    required this.amount,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'copies': copies,
      'rate': rate,
      'amount': amount,
    };
  }

  @override
  String toString() {
    return 'BillItemData(name: $name, copies: $copies, rate: $rate, amount: $amount)';
  }
}
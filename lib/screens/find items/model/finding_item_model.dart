class FindingItem {
  final String id;
  final String sessionId;
  final String productBarcode;
  final String status;
  final DateTime? foundAt;
  final String? foundBy;
  final DateTime? createdAt;

  const FindingItem({
    required this.id,
    required this.sessionId,
    required this.productBarcode,
    this.status = 'pending',
    this.foundAt,
    this.foundBy,
    this.createdAt,
  });

  bool get isFound => status.toLowerCase() == 'found';

  factory FindingItem.fromMap(Map<String, dynamic> map) {
    return FindingItem(
      id: map['id']?.toString() ?? '',
      sessionId: map['session_id']?.toString() ?? '',
      productBarcode: map['product_barcode'] as String? ?? '',
      status: map['status'] as String? ?? 'pending',
      foundAt: map['found_at'] != null
          ? DateTime.tryParse(map['found_at'].toString())
          : null,
      foundBy: map['found_by'] as String?,
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    final data = <String, dynamic>{
      'session_id': sessionId,
      'product_barcode': productBarcode,
      'status': status,
    };
    if (foundAt != null) {
      data['found_at'] = foundAt!.toIso8601String();
    }
    if (foundBy != null) {
      data['found_by'] = foundBy;
    }
    if (createdAt != null) {
      data['created_at'] = createdAt!.toIso8601String();
    }
    return data;
  }

  FindingItem copyWith({
    String? id,
    String? sessionId,
    String? productBarcode,
    String? status,
    DateTime? foundAt,
    String? foundBy,
    DateTime? createdAt,
  }) {
    return FindingItem(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      productBarcode: productBarcode ?? this.productBarcode,
      status: status ?? this.status,
      foundAt: foundAt ?? this.foundAt,
      foundBy: foundBy ?? this.foundBy,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}


class OrderModel {
  final String orderId;
  final String userId;
  final List<String> productIds;
  final double totalPrice;
  final String status; // pending, shipped, delivered
  final DateTime timestamp;

  OrderModel({
    required this.orderId,
    required this.userId,
    required this.productIds,
    required this.totalPrice,
    required this.status,
    required this.timestamp,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map, String docId) {
    return OrderModel(
      orderId: docId,
      userId: map['userId'] ?? '',
      productIds: List<String>.from(map['productIds'] ?? []),
      totalPrice: (map['totalPrice'] ?? 0).toDouble(),
      status: map['status'] ?? 'pending',
      timestamp: DateTime.parse(map['timestamp']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'productIds': productIds,
      'totalPrice': totalPrice,
      'status': status,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}

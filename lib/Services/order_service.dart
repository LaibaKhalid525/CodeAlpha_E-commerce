import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order_model.dart';

class OrderService {
  final _orderRef = FirebaseFirestore.instance.collection('orders');

  Future<void> placeOrder(OrderModel order) async {
    await _orderRef.add(order.toMap());
  }

  Stream<List<OrderModel>> getOrdersForUser(String userId) {
    return _orderRef.where('userId', isEqualTo: userId).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return OrderModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  Stream<List<OrderModel>> getOrdersForSeller(String sellerId) {
    return _orderRef
        .where('productSellerId', isEqualTo: sellerId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return OrderModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    await _orderRef.doc(orderId).update({'status': status});
  }
}

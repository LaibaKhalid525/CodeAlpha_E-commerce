import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class ProductService {
  final _productRef = FirebaseFirestore.instance.collection('products');

  Future<void> addProduct(ProductModel product) async {
    await _productRef.add(product.toMap());
  }

  Future<void> updateProduct(String id, Map<String, dynamic> data) async {
    await _productRef.doc(id).update(data);
  }

  Future<void> deleteProduct(String id) async {
    await _productRef.doc(id).delete();
  }

  Stream<List<ProductModel>> getAllProducts() {
    return _productRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return ProductModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  Stream<List<ProductModel>> getProductsBySeller(String sellerId) {
    return _productRef.where('sellerId', isEqualTo: sellerId).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return ProductModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {
  final _db = FirebaseFirestore.instance;

  Stream<List<Product>> productsStream() {
    return _db.collection('products').snapshots().map((snap) {
      return snap.docs
          .map((d) => Product.fromFirestore(d.id, d.data()))
          .toList();
    });
  }

  Stream<List<Product>> productsByCategoryStream(String category) {
    return _db
        .collection('products')
        .where('category', isEqualTo: category)
        .snapshots()
        .map((snap) {
      return snap.docs
          .map((d) => Product.fromFirestore(d.id, d.data()))
          .toList();
    });
  }
}
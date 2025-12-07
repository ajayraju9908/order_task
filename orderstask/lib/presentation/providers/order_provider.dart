import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:orderstask/data/models/ordertracking.dart';

class OrderProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<OrderTracking> _orders = [];
  bool _isLoading = false;
  String? _filterStatus;
  String? _error;
  StreamSubscription<QuerySnapshot>? _ordersSubscription;

  List<OrderTracking> get orders => _filteredOrders;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get filterStatus => _filterStatus;

  List<OrderTracking> get _filteredOrders {
    if (_filterStatus == null || _filterStatus == 'All') {
      return _orders;
    }
    return _orders.where((order) => order.status == _filterStatus).toList();
  }

  // Fetch orders from Firestore
  Future<void> fetchOrders() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // Using get() for one-time fetch
      final snapshot = await _firestore
          .collection('orders')
          .orderBy('createdAt', descending: true)
          .get();

      if (snapshot.docs.isEmpty) {
        _orders = [];
      } else {
        _orders = snapshot.docs.map((doc) {
          return OrderTracking.fromFirestore(
            doc.id,
            doc.data() as Map<String, dynamic>,
          );
        }).toList();
      }

      // Clear any previous error
      _error = null;
    } on FirebaseException catch (e) {
      _error = 'Firestore error: ${e.message}';
    } catch (e) {
      _error = 'Failed to fetch orders: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Real-time listener (optional advanced feature)
  void listenToOrders() {
    _ordersSubscription?.cancel();

    _ordersSubscription = _firestore
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen(
          (snapshot) {
            if (snapshot.docs.isNotEmpty) {
              _orders = snapshot.docs.map((doc) {
                return OrderTracking.fromFirestore(
                  doc.id,
                  doc.data() as Map<String, dynamic>,
                );
              }).toList();
              notifyListeners();
            }
          },
          onError: (error) {
            _error = 'Real-time error: $error';
            notifyListeners();
          },
        );
  }

  void setFilter(String? status) {
    _filterStatus = status;
    notifyListeners();
  }

  Future<void> addOrder(OrderTracking order) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Add to Firestore with auto-generated ID
      await _firestore.collection('orders').add(order.toMap());

      // Option 1: Fetch fresh data
      await fetchOrders();

      // Option 2: Add locally (optimistic update)
      // _orders.insert(0, order.copyWith(id: docRef.id));
      // notifyListeners();
    } on FirebaseException catch (e) {
      _error = 'Failed to add order: ${e.message}';
      throw Exception('Failed to add order');
    } catch (e) {
      _error = 'Failed to add order: $e';
      throw Exception('Failed to add order');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateOrder(String orderId, String newStatus) async {
    try {
      // Update in Firestore
      await _firestore.collection('orders').doc(orderId).update({
        'status': newStatus,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Update locally
      final index = _orders.indexWhere((order) => order.id == orderId);
      if (index != -1) {
        _orders[index] = _orders[index].copyWith(status: newStatus);
        notifyListeners();
      }
    } on FirebaseException catch (e) {
      _error = 'Failed to update order: ${e.message}';
      throw Exception('Update failed: ${e.message}');
    }
  }

  Future<void> deleteOrder(String orderId) async {
    try {
      // Delete from Firestore
      await _firestore.collection('orders').doc(orderId).delete();

      // Remove locally
      _orders.removeWhere((order) => order.id == orderId);
      notifyListeners();
    } on FirebaseException catch (e) {
      _error = 'Failed to delete order: ${e.message}';
      throw Exception('Delete failed: ${e.message}');
    }
  }

  Future<void> refreshFromServer() async {
    await fetchOrders();
  }

  // Clear all data
  void clearData() {
    _orders.clear();
    _filterStatus = null;
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _ordersSubscription?.cancel();
    super.dispose();
  }
}

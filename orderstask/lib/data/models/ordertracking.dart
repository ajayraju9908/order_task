import 'package:flutter/material.dart';

class OrderTracking {
  final String id;
  final String customerName;
  final String customerEmail;
  final String status;
  final double totalAmount;
  final DateTime createdAt;

  OrderTracking({
    required this.id,
    required this.customerName,
    required this.customerEmail,
    required this.status,
    required this.totalAmount,
    required this.createdAt,
  });

  // Factory constructor to create OrderTracking from Firestore document
  factory OrderTracking.fromFirestore(String id, Map<String, dynamic> data) {
    return OrderTracking(
      id: id,
      customerName: data['customerName'] ?? '',
      customerEmail: data['customerEmail'] ?? '',
      status: data['status'] ?? 'Pending',
      totalAmount: (data['totalAmount'] ?? 0.0).toDouble(),
      createdAt: data['createdAt'] != null
          ? DateTime.parse(data['createdAt'])
          : DateTime.now(),
    );
  }

  // Convert OrderTracking to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'customerName': customerName,
      'customerEmail': customerEmail,
      'status': status,
      'totalAmount': totalAmount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Copy method for immutability
  OrderTracking copyWith({
    String? id,
    String? customerName,
    String? customerEmail,
    String? status,
    double? totalAmount,
    DateTime? createdAt,
  }) {
    return OrderTracking(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerEmail: customerEmail ?? this.customerEmail,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // Helper method to get status color
  Color get statusColor {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.green;
      case 'processing':
        return Colors.orange;
      case 'pending':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  // Format amount for display
  String get formattedAmount {
    return '\$${totalAmount.toStringAsFixed(2)}';
  }
}
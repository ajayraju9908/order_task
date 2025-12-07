

// import 'package:flutter/material.dart';
// import 'package:orderstask/data/models/ordertracking.dart';
// import 'package:orderstask/presentation/providers/order_provider.dart';
// import 'package:provider/provider.dart';
// import 'package:intl/intl.dart';

// class OrderCard extends StatelessWidget {
//   final OrderTracking order;

//   const OrderCard({super.key, required this.order});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: Colors.white,
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       elevation: 2,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Order ID and Status
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Order #${_formatOrderId(order.id)}',
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     color: Colors.grey,
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: _getStatusColor(order.status).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(16),
//                     border: Border.all(
//                       color: _getStatusColor(order.status).withOpacity(0.3),
//                     ),
//                   ),
//                   child: Text(
//                     order.status,
//                     style: TextStyle(
//                       color: _getStatusColor(order.status),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
            
//             // Customer Information
//             Text(
//               order.customerName,
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//             ),
//             const SizedBox(height: 4),
//             Text(
//               order.customerEmail,
//               style: const TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey,
//               ),
//             ),
//             const SizedBox(height: 16),
            
//             // Amount and Date
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Total Amount',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       '\$${order.totalAmount.toStringAsFixed(2)}',
//                       style: const TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.blue,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     const Text(
//                       'Created',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       DateFormat('MMM dd, yyyy').format(order.createdAt),
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
            
//             // Action Buttons
//             Row(
//   children: [
//     Expanded(
//       child: ElevatedButton.icon(
//         onPressed: () => _showUpdateStatusDialog(context),
//         icon: const Icon(Icons.edit, size: 16),
//         label: const Text('Update Status'),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.blue,      // Blue color
//           foregroundColor: Colors.white,     // White text + icon
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(8), // Radius 8
//           ),
//           padding: const EdgeInsets.symmetric(vertical: 12),
//         ),
//       ),
//     ),

//     const SizedBox(width: 8),

//     IconButton(
//       icon: const Icon(Icons.delete_outline),
//       onPressed: () => _confirmDelete(context),
//       color: Colors.red,
//     ),
//   ],
// )

//             // Row(
//             //   children: [
//             //     Expanded(
//             //       child: OutlinedButton.icon(
//             //         onPressed: () => _showUpdateStatusDialog(context),
//             //         icon: const Icon(Icons.edit, size: 16),
//             //         label: const Text('Update Status'),
//             //       ),
//             //     ),
//             //     const SizedBox(width: 8),
//             //     IconButton(
//             //       icon: const Icon(Icons.delete_outline),
//             //       onPressed: () => _confirmDelete(context),
//             //       color: Colors.red,
//             //     ),
//             //   ],
//             // ),
//           ],
//         ),
//       ),
//     );
//   }

//   String _formatOrderId(String id) {
//     if (id.length > 8) {
//       return id.substring(0, 8).toUpperCase();
//     }
//     return id.toUpperCase();
//   }

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed':
//         return Colors.green;
//       case 'processing':
//         return Colors.orange;
//       case 'pending':
//         return Colors.blue;
//       default:
//         return Colors.grey;
//     }
//   }

//   void _showUpdateStatusDialog(BuildContext context) {
    
//     final orderProvider = Provider.of<OrderProvider>(context, listen: false);
//     String selectedStatus = order.status;
    
//     final statusOptions = ['Pending', 'Processing', 'Completed'];
    
//     showDialog(
      
//       context: context,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setState) {
//             return AlertDialog(
//                backgroundColor: Colors.white, 
//               title: const Text('Update Order Status'),
//               content: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: statusOptions.map((status) {
//                   return RadioListTile<String>(
//                     title: Text(status),
//                     value: status,
//                     groupValue: selectedStatus,
//                     onChanged: (value) {
//                       setState(() => selectedStatus = value!);
//                     },
//                     secondary: Icon(
//                       _getStatusIcon(status),
//                       color: _getStatusColor(status),
//                     ),
//                   );
//                 }).toList(),
//               ),
//               actions: [
//   TextButton(
//     onPressed: () => Navigator.pop(context),
//     child: const Text(
//       'Cancel',
//       style: TextStyle(color: Colors.grey), // 🔹 Cancel button color
//     ),
//   ),
//   ElevatedButton(
//     style: ElevatedButton.styleFrom(
//       backgroundColor: Colors.blue,     // 🔵 Blue background
//       foregroundColor: Colors.white,    // 🔹 White text
//     ),
//     onPressed: () {
//       Navigator.pop(context);
//       orderProvider.updateOrder(order.id, selectedStatus);
//     },
//     child: const Text('Update'),
//   ),
// ],

//               // actions: [
//               //   TextButton(
//               //     onPressed: () => Navigator.pop(context),
//               //     child: const Text('Cancel'),
//               //   ),
//               //   ElevatedButton(
//               //     onPressed: () {
//               //       Navigator.pop(context);
//               //       orderProvider.updateOrder(order.id, selectedStatus);
//               //     },
//               //     child: const Text('Update'),
//               //   ),
//               // ],
//             );
//           },
//         );
//       },
//     );
//   }

//   IconData _getStatusIcon(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed':
//         return Icons.check_circle;
//       case 'processing':
//         return Icons.sync;
//       case 'pending':
//         return Icons.pending;
//       default:
//         return Icons.circle;
//     }
//   }

//   void _confirmDelete(BuildContext context) {
//     final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Delete Order?'),
//         content: Text(
//           'Are you sure you want to delete order #${_formatOrderId(order.id)}?',
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(context);
//               orderProvider.deleteOrder(order.id);
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.red,
//             ),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:orderstask/core/constants/app_colors.dart';
import 'package:orderstask/core/constants/strings.dart';
import 'package:orderstask/data/models/ordertracking.dart';
import 'package:orderstask/presentation/providers/order_provider.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class OrderCard extends StatelessWidget {
  final OrderTracking order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;
    final isPortrait = mediaQuery.orientation == Orientation.portrait;
    
    // Calculate responsive values
    final cardPadding = isPortrait
        ? screenWidth * 0.04  // 4% of screen width
        : screenWidth * 0.03; // 3% of screen width
    
    final cardMargin = EdgeInsets.symmetric(
      horizontal: screenWidth * 0.04,
      vertical: screenWidth * 0.02,
    );
    
    final spacingSmall = screenHeight * 0.01;  // 1% of screen height
    final spacingMedium = screenHeight * 0.02; // 2% of screen height
    final spacingLarge = screenHeight * 0.025; // 2.5% of screen height
    
    final titleFontSize = isPortrait
        ? screenHeight * 0.022  // 2.2% of screen height
        : screenHeight * 0.026; // 2.6% of screen height
    
    final bodyFontSize = isPortrait
        ? screenHeight * 0.018  // 1.8% of screen height
        : screenHeight * 0.022; // 2.2% of screen height
    
    final smallFontSize = isPortrait
        ? screenHeight * 0.016  // 1.6% of screen height
        : screenHeight * 0.02;  // 2% of screen height
    
    final buttonHeight = isPortrait
        ? screenHeight * 0.05   // 5% of screen height
        : screenHeight * 0.06;  // 6% of screen height
    
    final buttonFontSize = isPortrait
        ? screenHeight * 0.016  // 1.6% of screen height
        : screenHeight * 0.02;  // 2% of screen height

    return Card(
      color: AppColors.white,
      margin: cardMargin,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(screenHeight * 0.015),
      ),
      child: Padding(
        padding: EdgeInsets.all(cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order ID and Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #${_formatOrderId(order.id)}',
                  style: TextStyle(
                    fontSize: smallFontSize,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textGrey,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.03,
                    vertical: screenHeight * 0.005,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(order.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(screenHeight * 0.02),
                    border: Border.all(
                      color: _getStatusColor(order.status).withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    order.status,
                    style: TextStyle(
                      color: _getStatusColor(order.status),
                      fontSize: smallFontSize * 0.9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: spacingMedium),
            
            // Customer Information
            Text(
              order.customerName,
              style: TextStyle(
                fontSize: titleFontSize,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            
            SizedBox(height: spacingSmall),
            
            Text(
              order.customerEmail,
              style: TextStyle(
                fontSize: bodyFontSize,
                color: AppColors.textGrey,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            
            SizedBox(height: spacingLarge),
            
            // Amount and Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Total Amount
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Amount',
                      style: TextStyle(
                        fontSize: smallFontSize,
                        color: AppColors.textGrey,
                      ),
                    ),
                    SizedBox(height: spacingSmall),
                    Text(
                      '\$${order.totalAmount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: titleFontSize * 1.2,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  ],
                ),
                
                // Created Date
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Created',
                      style: TextStyle(
                        fontSize: smallFontSize,
                        color: AppColors.textGrey,
                      ),
                    ),
                    SizedBox(height: spacingSmall),
                    Text(
                      DateFormat('MMM dd, yyyy').format(order.createdAt),
                      style: TextStyle(
                        fontSize: bodyFontSize,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            
            SizedBox(height: spacingLarge),
            
            // Action Buttons
            Row(
              children: [
                // Update Status Button
                Expanded(
                  child: SizedBox(
                    height: buttonHeight,
                    child: ElevatedButton.icon(
                      onPressed: () => _showUpdateStatusDialog(context),
                      icon: Icon(
                        Icons.edit,
                        size: buttonFontSize * 1.2,
                      ),
                      label: Text(
                        'Update Status',
                        style: TextStyle(
                          fontSize: buttonFontSize,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonBlue,
                        foregroundColor: AppColors.textWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(screenHeight * 0.01),
                        ),
                      ),
                    ),
                  ),
                ),
                
                SizedBox(width: screenWidth * 0.02),
                
                // Delete Button
                SizedBox(
                  width: buttonHeight,
                  height: buttonHeight,
                  child: IconButton(
                    icon: Icon(
                      Icons.delete_outline,
                      size: buttonFontSize * 1.5,
                    ),
                    onPressed: () => _confirmDelete(context),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.buttonRed,
                      side: BorderSide(
                        color: AppColors.buttonRed.withOpacity(0.3),
                        width: 1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(screenHeight * 0.01),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatOrderId(String id) {
    if (id.length > 8) {
      return id.substring(0, 8).toUpperCase();
    }
    return id.toUpperCase();
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return AppColors.green;
      case 'processing':
        return AppColors.orange;
      case 'pending':
        return AppColors.primaryBlue;
      default:
        return AppColors.textGrey;
    }
  }

  void _showUpdateStatusDialog(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    String selectedStatus = order.status;
    
    final statusOptions = ['Pending', 'Processing', 'Completed'];
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;
    final isPortrait = mediaQuery.orientation == Orientation.portrait;
    
    final dialogFontSize = isPortrait
        ? screenHeight * 0.018  // 1.8% of screen height
        : screenHeight * 0.022; // 2.2% of screen height
    
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: AppColors.backgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(screenHeight * 0.02),
              ),
              child: Padding(
                padding: EdgeInsets.all(screenWidth * 0.05),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      'Update Order Status',
                      style: TextStyle(
                        fontSize: dialogFontSize * 1.3,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    
                    SizedBox(height: screenHeight * 0.03),
                    
                    // Status Options
                    ...statusOptions.map((status) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: screenHeight * 0.015),
                        child: RadioListTile<String>(
                          title: Text(
                            status,
                            style: TextStyle(
                              fontSize: dialogFontSize,
                              color: AppColors.black,
                            ),
                          ),
                          value: status,
                          groupValue: selectedStatus,
                          onChanged: (value) {
                            setState(() => selectedStatus = value!);
                          },
                          secondary: Icon(
                            _getStatusIcon(status),
                            color: _getStatusColor(status),
                            size: dialogFontSize * 1.5,
                          ),
                          activeColor: AppColors.primaryBlue,
                          tileColor: AppColors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(screenHeight * 0.01),
                          ),
                          dense: true,
                        ),
                      );
                    }).toList(),
                    
                    SizedBox(height: screenHeight * 0.03),
                    
                    // Action Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.textGrey,
                          ),
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              fontSize: dialogFontSize,
                            ),
                          ),
                        ),
                        SizedBox(width: screenWidth * 0.03),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.buttonBlue,
                            foregroundColor: AppColors.textWhite,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(screenHeight * 0.01),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.06,
                              vertical: screenHeight * 0.015,
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                            orderProvider.updateOrder(order.id, selectedStatus);
                          },
                          child: Text(
                            'Update',
                            style: TextStyle(
                              fontSize: dialogFontSize,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Icons.check_circle;
      case 'processing':
        return Icons.sync;
      case 'pending':
        return Icons.pending;
      default:
        return Icons.circle;
    }
  }

  void _confirmDelete(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;
    final isPortrait = mediaQuery.orientation == Orientation.portrait;
    
    final dialogFontSize = isPortrait
        ? screenHeight * 0.018  // 1.8% of screen height
        : screenHeight * 0.022; // 2.2% of screen height
    
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: AppColors.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(screenHeight * 0.02),
        ),
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.05),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                'Delete Order?',
                style: TextStyle(
                  fontSize: dialogFontSize * 1.3,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              
              SizedBox(height: screenHeight * 0.02),
              
              // Content
              Text(
                'Are you sure you want to delete order #${_formatOrderId(order.id)}?',
                style: TextStyle(
                  fontSize: dialogFontSize,
                  color: AppColors.textGrey600,
                ),
              ),
              
              SizedBox(height: screenHeight * 0.03),
              
              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textGrey,
                    ),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: dialogFontSize,
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.03),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttonRed,
                      foregroundColor: AppColors.textWhite,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(screenHeight * 0.01),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.06,
                        vertical: screenHeight * 0.015,
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      orderProvider.deleteOrder(order.id);
                    },
                    child: Text(
                      'Delete',
                      style: TextStyle(
                        color: AppColors.backgroundColor,
                        fontSize: dialogFontSize,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
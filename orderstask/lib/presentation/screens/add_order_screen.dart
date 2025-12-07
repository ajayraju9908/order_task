import 'package:flutter/material.dart';
import 'package:orderstask/core/constants/app_colors.dart';

import 'package:orderstask/core/constants/strings.dart';
import 'package:orderstask/data/models/ordertracking.dart';
import 'package:orderstask/presentation/providers/order_provider.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AddOrderScreen extends StatefulWidget {
  const AddOrderScreen({super.key});

  @override
  State<AddOrderScreen> createState() => _AddOrderScreenState();
}

class _AddOrderScreenState extends State<AddOrderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _amountController = TextEditingController();
  String _selectedStatus = AppStrings.orderStatusPending;

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.iconWhite),
        backgroundColor: AppColors.greyBackground,
        title: const Text(
          AppStrings.addOrder,
          style: TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 22),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: AppStrings.customerName,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppStrings.enterCustomerName;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: AppStrings.customerEmail,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppStrings.enterCustomerEmail;
                  }
                  if (!value.contains('@')) {
                    return AppStrings.invalidEmail;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _amountController,
                decoration: InputDecoration(
                  labelText: AppStrings.totalAmount,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.attach_money),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return AppStrings.enterAmount;
                  }
                  if (double.tryParse(value) == null) {
                    return AppStrings.enterValidAmount;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _selectedStatus,
                decoration: InputDecoration(
                  labelText: AppStrings.status,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.stairs),
                ),
                items:
                    [
                          AppStrings.orderStatusPending,
                          AppStrings.orderStatusProcessing,
                          AppStrings.orderStatusCompleted,
                        ]
                        .map(
                          (status) => DropdownMenuItem(
                            value: status,
                            child: Text(status),
                          ),
                        )
                        .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedStatus = value!;
                  });
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonBlue,
                    foregroundColor: AppColors.textWhite,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: orderProvider.isLoading
                      ? null
                      : () async {
                          if (_formKey.currentState!.validate()) {
                            try {
                              final newOrder = OrderTracking(
                                id: const Uuid().v4(),
                                customerName: _nameController.text,
                                customerEmail: _emailController.text,
                                status: _selectedStatus,
                                totalAmount: double.parse(
                                  _amountController.text,
                                ),
                                createdAt: DateTime.now(),
                              );

                              await orderProvider.addOrder(newOrder);

                              Fluttertoast.showToast(
                                msg: AppStrings.orderAddedSuccessfully,
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.BOTTOM,
                                backgroundColor: AppColors.toastGreen,
                                textColor: AppColors.textWhite,
                              );

                              Navigator.pop(context);
                            } catch (e) {
                              Fluttertoast.showToast(
                                msg: '${AppStrings.error}: $e',
                                toastLength: Toast.LENGTH_LONG,
                                gravity: ToastGravity.BOTTOM,
                                backgroundColor: AppColors.toastRed,
                                textColor: AppColors.textWhite,
                              );
                            }
                          }
                        },
                  child: orderProvider.isLoading
                      ? const CircularProgressIndicator(color: AppColors.white)
                      : Text(
                          AppStrings.addOrderButton,
                          style: const TextStyle(fontSize: 16),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _amountController.dispose();
    super.dispose();
  }
}

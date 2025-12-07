
import 'package:flutter/material.dart';
import 'package:orderstask/core/constants/app_colors.dart';
import 'package:orderstask/core/constants/strings.dart';
import 'package:orderstask/core/widgets/order_card.dart';
import 'package:orderstask/presentation/providers/auth_provider.dart';
import 'package:orderstask/presentation/providers/order_provider.dart';
import 'package:orderstask/presentation/screens/ProfileScreen.dart';
import 'package:orderstask/presentation/screens/add_order_screen.dart';
import 'package:orderstask/presentation/screens/login_screen.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class OrderListScreen extends StatefulWidget {
  const OrderListScreen({super.key});

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  bool _isInitialLoading = true;

  @override
  void initState() {
    super.initState();
    // Initial data fetch
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);

    try {
      await orderProvider.fetchOrders();
    } catch (e) {
      // Error handled in provider
    } finally {
      setState(() {
        _isInitialLoading = false;
      });
    }
  }

  Widget _buildLoadingState(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: AppColors.primaryBlue,
          ),
          SizedBox(height: screenHeight * 0.02),
          Text(
            AppStrings.loadingOrders,
            style: TextStyle(
              fontSize: isPortrait ? screenHeight * 0.02 : screenHeight * 0.025,
              color: AppColors.textGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error, BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
    
    return Center(
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: isPortrait ? screenHeight * 0.1 : screenHeight * 0.12,
              color: AppColors.red,
            ),
            SizedBox(height: screenHeight * 0.02),
            Text(
              AppStrings.failedToLoadOrders,
              style: TextStyle(
                fontSize: isPortrait ? screenHeight * 0.023 : screenHeight * 0.028,
                color: AppColors.red.withOpacity(0.7),
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: screenHeight * 0.015),
            Text(
              error,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isPortrait ? screenHeight * 0.018 : screenHeight * 0.022,
                color: AppColors.textGrey,
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            ElevatedButton.icon(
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
                setState(() {
                  _isInitialLoading = true;
                });
                _loadInitialData();
              },
              icon: Icon(Icons.refresh, size: screenHeight * 0.025),
              label: Text(
                AppStrings.tryAgain,
                style: TextStyle(
                  fontSize: isPortrait ? screenHeight * 0.018 : screenHeight * 0.022,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    final isFiltered =
        orderProvider.filterStatus != null &&
        orderProvider.filterStatus != 'All';
    
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: isPortrait ? screenHeight * 0.12 : screenHeight * 0.15,
              color: AppColors.grey300,
            ),
            SizedBox(height: screenHeight * 0.03),
            Text(
              isFiltered ? AppStrings.noMatchingOrders : AppStrings.noOrdersYet,
              style: TextStyle(
                fontSize: isPortrait ? screenHeight * 0.024 : screenHeight * 0.028,
                color: AppColors.textGrey600,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: screenHeight * 0.015),
            Text(
              isFiltered
                  ? AppStrings.tryChangingFilterSettings
                  : AppStrings.startByAddingFirstOrder,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isPortrait ? screenHeight * 0.018 : screenHeight * 0.022,
                color: AppColors.textGrey500,
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            if (isFiltered)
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
                onPressed: () => orderProvider.setFilter('All'),
                child: Text(
                  AppStrings.clearFilter,
                  style: TextStyle(
                    fontSize: isPortrait ? screenHeight * 0.018 : screenHeight * 0.022,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersList(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);
    final orders = orderProvider.orders;
    final screenWidth = MediaQuery.of(context).size.width;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return RefreshIndicator(
      color: AppColors.primaryBlue,
      backgroundColor: AppColors.backgroundColor,
      onRefresh: () async {
        await orderProvider.refreshFromServer();
      },
      child: ListView.separated(
        padding: EdgeInsets.all(screenWidth * 0.04),
        itemCount: orders.length,
        separatorBuilder: (context, index) => SizedBox(
          height: isPortrait ? screenWidth * 0.03 : screenWidth * 0.02,
        ),
        itemBuilder: (context, index) {
          final order = orders[index];
          return OrderCard(order: order);
        },
      ),
    );
  }

  Widget _buildAppBarTitle(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);
    final totalOrders = orderProvider.orders.length;
    final isFiltered =
        orderProvider.filterStatus != null &&
        orderProvider.filterStatus != 'All';
    
    final screenHeight = MediaQuery.of(context).size.height;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    if (isFiltered) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.orders,
            style: TextStyle(
              fontSize: isPortrait ? screenHeight * 0.022 : screenHeight * 0.026,
              color: AppColors.textWhite,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '${orderProvider.orders.length} ${orderProvider.filterStatus?.toLowerCase()} ${AppStrings.orders.toLowerCase()}',
            style: TextStyle(
              fontSize: isPortrait ? screenHeight * 0.014 : screenHeight * 0.016,
              color: AppColors.textGrey,
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.orders,
          style: TextStyle(
            fontSize: isPortrait ? screenHeight * 0.022 : screenHeight * 0.026,
            color: AppColors.textWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          '$totalOrders ${AppStrings.totalOrders}',
          style: TextStyle(
            fontSize: isPortrait ? screenHeight * 0.014 : screenHeight * 0.016,
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.greyBackground,
        title: _buildAppBarTitle(context),
        actions: [
          // Filter button
          PopupMenuButton<String>(
            color: AppColors.backgroundColor,
            onSelected: (value) {
              orderProvider.setFilter(value);
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'All',
                child: Row(
                  children: [
                    Icon(
                      Icons.filter_alt_off,
                      size: screenHeight * 0.025,
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Text(
                      AppStrings.allOrders,
                      style: TextStyle(
                        fontSize: screenHeight * 0.018,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'Pending',
                child: Row(
                  children: [
                    Icon(
                      Icons.pending,
                      color: AppColors.primaryBlue,
                      size: screenHeight * 0.025,
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Text(
                      AppStrings.pending,
                      style: TextStyle(
                        fontSize: screenHeight * 0.018,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'Processing',
                child: Row(
                  children: [
                    Icon(
                      Icons.sync,
                      color: AppColors.orange,
                      size: screenHeight * 0.025,
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Text(
                      AppStrings.processing,
                      style: TextStyle(
                        fontSize: screenHeight * 0.018,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'Completed',
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColors.green,
                      size: screenHeight * 0.025,
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Text(
                      AppStrings.completed,
                      style: TextStyle(
                        fontSize: screenHeight * 0.018,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            child: Padding(
              padding: EdgeInsets.all(screenWidth * 0.02),
              child: Stack(
                children: [
                  Icon(
                    Icons.filter_list,
                    color: AppColors.iconWhite,
                    size: screenHeight * 0.028,
                  ),
                  if (orderProvider.filterStatus != null &&
                      orderProvider.filterStatus != 'All')
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: EdgeInsets.all(screenWidth * 0.005),
                        decoration: const BoxDecoration(
                          color: AppColors.primaryBlue,
                          shape: BoxShape.circle,
                        ),
                        constraints: BoxConstraints(
                          minWidth: screenWidth * 0.03,
                          minHeight: screenWidth * 0.03,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Profile button
          // IconButton(
          //   icon: Icon(
          //     Icons.person_outline,
          //     color: AppColors.iconWhite,
          //     size: screenHeight * 0.028,
          //   ),
          //   onPressed: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(builder: (_) => const ProfileScreen()),
          //     );
          //   },
          // ),


  // IconButton(
  //           icon: Icon(
  //             Icons.logout,
  //             color: AppColors.iconWhite,
  //             size: screenHeight * 0.028,
  //           ),
  //           onPressed: ()  async {
  //             final authProvider = Provider.of<AuthProvider>(context,listen: false);
  //            await authProvider.logout();
  //                           await Navigator.pushAndRemoveUntil(
  //                             context,
  //                             MaterialPageRoute(
  //                               builder: (context) => const LoginScreen(),
  //                             ),
  //                             (route) => false,
  //                           );
  //           },
  //         ),

         
          SizedBox(width: screenWidth * 0.04),
        ],
      ),
      body: _isInitialLoading
          ? _buildLoadingState(context)
          : orderProvider.error != null && orderProvider.orders.isEmpty
          ? _buildErrorState(orderProvider.error!, context)
          : orderProvider.orders.isEmpty
          ? _buildEmptyState(context)
          : _buildOrdersList(context),
      floatingActionButton: SizedBox(
        width: isPortrait ? screenWidth * 0.15 : screenWidth * 0.1,
        height: isPortrait ? screenWidth * 0.15 : screenWidth * 0.1,
        child: FloatingActionButton(
          backgroundColor: AppColors.blueAccent,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddOrderScreen()),
            );
          },
          child: Icon(
            Icons.add,
            color: AppColors.white,
            size: isPortrait ? screenWidth * 0.07 : screenWidth * 0.06,
          ),
        ),
      ),
    );
  }
}
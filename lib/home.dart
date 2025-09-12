import 'package:flutter/material.dart';
import 'package:resto_home_page/models/order_model.dart';
import 'package:resto_home_page/services/order_service.dart';
import 'package:resto_home_page/widgets/side_bar.dart';
import 'package:resto_home_page/widgets/table_card.dart';
import 'package:resto_home_page/widgets/top_navigation.dart';

class DashboardScreen extends StatefulWidget {
  DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  Order? selectedOrder;

  Future<List<Order>> fetchOrders() async {
    final service = OrderService();
    final response = await service.fetchOrders();

    final orders = response?.data ?? [];
    orders.sort((a, b) => a.tableId.compareTo(b.tableId));
    return orders;
  }

  void _openDrawerWithOrder(BuildContext context, Order order) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Order Details',
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Align(
          alignment: Alignment.centerLeft,
          child: Material(
            child: Container(
              width: 360,
              height: MediaQuery.of(context).size.height,
              child: OrderDetailsScreen(order: order),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(-1.0, 0.0),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        );
      },
    );
  }

  void _selectOrder(Order order) {
    setState(() {
      selectedOrder = order;
    });
    _scaffoldKey.currentState!.openDrawer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color.fromARGB(255, 250, 248, 248),
      body: Row(
        children: [
          const Sidebar(),
          Expanded(
            child: Column(
              children: [
                const TopNavigation(),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tables Overview',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 30),
                        Expanded(
                          child: FutureBuilder<List<Order>>(
                            future: fetchOrders(),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return const Center(child: CircularProgressIndicator());
                              } else if (snapshot.hasError) {
                                return Center(child: Text("Error: ${snapshot.error}"));
                              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                return const Center(child: Text("No orders found"));
                              }

                              final orders = snapshot.data!;

                              return GridView.count(
                                crossAxisCount: 3,
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                                childAspectRatio: 1.2,
                                children: orders.map((order) {
                                  return GestureDetector(
                                    onTap: () => _openDrawerWithOrder(context, order),
                                    child: TableCard(
                                      table: "T${order.tableId}",
                                      items: order.items.map((e) {
                                        return "${e.itemName} (${e.quantity})";
                                      }).toList(),
                                      time: order.createDate.split(" ").last,
                                      status: order.orderStatus == "1"
                                          ? "Completed"
                                          : "Pending",
                                      bgColor: order.orderStatus == "1"
                                          ? const Color.fromARGB(255, 232, 245, 232)
                                          : const Color(0xFFE6F3FF),
                                    ),
                                  );
                                }).toList(),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OrderDetailsScreen extends StatefulWidget {
  final Order order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  late String currentStatus;

  @override
  void initState() {
    super.initState();
    currentStatus = _getStatusText(widget.order.orderStatus);
  }

  String _getStatusText(String status) {
    switch (status) {
      case "0":
        return "Pending";
      case "1":
        return "Completed";
      case "2":
        return "Cooked";
      case "3":
        return "Served";
      case "4":
        return "Disposed";
      default:
        return "Pending";
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case "Pending":
        return Colors.orange;
      case "Completed":
        return Colors.green;
      case "Cooked":
        return Colors.blue;
      case "Served":
        return Colors.purple;
      case "Disposed":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _updateStatus(String newStatus) {
    setState(() {
      currentStatus = newStatus;
    });

  }

  double _calculateTotal() {
    return 20;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
             color: Color(0xFFFF8C00),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Table ${widget.order.tableId}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 5, 5, 5),
                        ),
                      ),
                      Text(
                        'Order Time: ${widget.order.createDate}',
                        style: TextStyle(
                          fontSize: 14,
                          color: const Color.fromARGB(255, 246, 247, 247),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Order Items:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: widget.order.items.length,
              itemBuilder: (context, index) {
                final item = widget.order.items[index];
                return _buildOrderItem(
                  item.itemName,
                  'x${item.quantity}',
                  'price : 40'
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          _buildOrderSummary(_calculateTotal()),
          const SizedBox(height: 8),
          _buildStatusButtons(),
        ],
      ),
    );
  }

  Widget _buildOrderItem(String name, String quantity, String details) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.restaurant_menu, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 16, color: Colors.orange)),
                Text(quantity, style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 10, 10, 10))),
                Text(details, style: const TextStyle(fontSize: 14, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(double amount) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Total Amount: ₹${amount.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Row(
          children: [
            const Text('Current status: ', style: TextStyle(fontSize: 14, color: Color.fromARGB(255, 143, 6, 6))),
            Text(
              currentStatus,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: _getStatusColor(currentStatus),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: currentStatus == "Pending" ? null : () => _updateStatus("Pending"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: currentStatus == "Pending" 
                      ? const Color.fromARGB(255, 223, 130, 240)
                      : null,
                ),
                child: Text(currentStatus == "Pending" ? '✔ Pending' : 'Mark as Pending'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton(
                onPressed: currentStatus == "Cooked" ? null : () => _updateStatus("Cooked"),
                child: Text(currentStatus == "Cooked" ? '✔ Cooked' : 'Mark as Cooked'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: currentStatus == "Served" ? null : () => _updateStatus("Served"),
                child: Text(currentStatus == "Served" ? '✔ Served' : 'Mark as Served'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton(
                onPressed: currentStatus == "Disposed" ? null : () => _updateStatus("Disposed"),
                child: Text(currentStatus == "Disposed" ? '✔ Disposed' : 'Mark as Disposed'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'package:resto_home_page/models/order_model.dart';
import 'package:resto_home_page/services/order_service.dart';
import 'package:resto_home_page/widgets/side_bar.dart';
import 'package:resto_home_page/widgets/table_card.dart';
import 'package:resto_home_page/widgets/top_navigation.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

 Future<List<Order>> fetchOrders() async {
  final service = OrderService();
  final response = await service.fetchOrders();

  final orders = response?.data ?? [];
  orders.sort((a, b) => a.tableId.compareTo(b.tableId));
  return orders;
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                                  return TableCard(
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

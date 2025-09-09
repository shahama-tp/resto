import 'package:flutter/material.dart';

class TableCard extends StatelessWidget {
  final String table;
  final String status;
  final String time;
  final List<String> items; 
  final Color bgColor;

  const TableCard({
    Key? key,
    required this.table,
    required this.status,
    required this.bgColor,
    this.time = '',
    this.items = const [], 
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (status.toLowerCase()) {
      case 'pending':
        statusColor = const Color(0xFFFF8C00);
        break;
      case 'preparing':
        statusColor = const Color(0xFF4A90E2);
        break;
      case 'completed':
        statusColor = const Color(0xFF5CB85C);
        break;
      default:
        statusColor = Colors.grey;
    }

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        children: [
        
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.7),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Text(
                  table,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const Spacer(),
                const Text(
                  'View In Detail',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: status == 'No Order'
                  ? const Center(
                      child: Text(
                        'No Order',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var item in items)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(
                              item,
                              style: TextStyle(
                                fontSize: items.first == item ? 14 : 13,
                                fontWeight: items.first == item
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                                color: items.first == item
                                    ? Colors.black87
                                    : Colors.black54,
                              ),
                            ),
                          ),
                        const Spacer(),
                        Row(
                          children: [
                            if (time.isNotEmpty)
                              Text(
                                time,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black45,
                                ),
                              ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: statusColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                status,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

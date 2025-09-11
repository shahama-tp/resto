class OrderResponse {
  final String status;
  final List<Order> data;

  OrderResponse({
    required this.status,
    required this.data,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      status: json['status'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => Order.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class Order {
  final String orderId;
  final String restaurantId;
  final String tableId;
  final String totalAmount;
  final String orderStatus;
  final String customerPhone;
  final String paymentStatus;
  final String createDate;
  final String modifiedDate;
  final List<OrderItem> items;

  Order({
    required this.orderId,
    required this.restaurantId,
    required this.tableId,
    required this.totalAmount,
    required this.orderStatus,
    required this.customerPhone,
    required this.paymentStatus,
    required this.createDate,
    required this.modifiedDate,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['order_id'] ?? '',
      restaurantId: json['restaurant_id'] ?? '',
      tableId: json['table_id'] ?? '',
      totalAmount: json['total_amount'] ?? '',
      orderStatus: json['order_status'] ?? '',
      customerPhone: json['customer_phone'] ?? '',
      paymentStatus: json['payment_status'] ?? '',
      createDate: json['create_date'] ?? '',
      modifiedDate: json['modified_date'] ?? '',
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => OrderItem.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class OrderItem {
  final String id;
  final String restaurantId;
  final String orderId;
  final String tableId;
  final String itemName;
  final String itemId;
  final String note;
  final String type;
  final String quantity;
  final String totalAmount;
  final String customerPhone;
  final String createdDate;
  final String modifiedDate;

  OrderItem({
    required this.id,
    required this.restaurantId,
    required this.orderId,
    required this.tableId,
    required this.itemName,
    required this.itemId,
    required this.note,
    required this.type,
    required this.quantity,
    required this.totalAmount,
    required this.customerPhone,
    required this.createdDate,
    required this.modifiedDate,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] ?? '',
      restaurantId: json['restaurant_id'] ?? '',
      orderId: json['order_id'] ?? '',
      tableId: json['table_id'] ?? '',
      itemName: json['item_name'] ?? '',
      itemId: json['item_id'] ?? '',
      note: json['note'] ?? '',
      type: json['type'] ?? '',
      quantity: json['quantity'] ?? '',
      totalAmount: json['total_amount'] ?? '',
      customerPhone: json['customer_phone'] ?? '',
      createdDate: json['created_date'] ?? '',
      modifiedDate: json['modified_date'] ?? '',
    );
  }
}

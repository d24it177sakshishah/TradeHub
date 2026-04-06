enum OrderStatus { placed, confirmed, shipped, delivered, cancelled }

class OrderModel {
  final String id;
  final String productId;
  final String productTitle;
  final String productImageUrl;
  final String buyerId;
  final String sellerId;
  final double amount;
  final String paymentMethod;
  final OrderStatus status;
  final DateTime placedAt;
  final List<OrderEvent> events;
  final String shippingAddress;

  const OrderModel({
    required this.id,
    required this.productId,
    required this.productTitle,
    required this.productImageUrl,
    required this.buyerId,
    required this.sellerId,
    required this.amount,
    required this.paymentMethod,
    required this.status,
    required this.placedAt,
    required this.events,
    required this.shippingAddress,
  });
}

class OrderEvent {
  final String title;
  final String description;
  final DateTime timestamp;
  final bool isCompleted;

  const OrderEvent({
    required this.title,
    required this.description,
    required this.timestamp,
    required this.isCompleted,
  });
}

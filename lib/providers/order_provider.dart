import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../services/mock_data_service.dart';

class OrderProvider extends ChangeNotifier {
  final List<OrderModel> _orders = [];
  bool _isLoading = false;

  List<OrderModel> get orders => _orders;
  bool get isLoading => _isLoading;

  Future<OrderModel> placeOrder({
    required String productId,
    required String productTitle,
    required String productImageUrl,
    required String buyerId,
    required String sellerId,
    required double amount,
    required String paymentMethod,
    required String shippingAddress,
  }) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 1500));
    final order = MockDataService.getSampleOrder(productId);
    _orders.insert(0, order);
    _isLoading = false;
    notifyListeners();
    return order;
  }

  OrderModel? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((o) => o.id == orderId);
    } catch (_) {
      return MockDataService.getSampleOrder('p1');
    }
  }
}

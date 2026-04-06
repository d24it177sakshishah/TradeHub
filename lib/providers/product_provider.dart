import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/mock_data_service.dart';

class ProductProvider extends ChangeNotifier {
  List<ProductModel> _products = [];
  List<ProductModel> _filteredProducts = [];
  bool _isLoading = false;
  String _searchQuery = '';
  String _selectedCategory = 'All';
  String _sortBy = 'Newest';
  double _minPrice = 0;
  double _maxPrice = 10000;
  String _selectedCondition = '';

  List<ProductModel> get products => _products;
  List<ProductModel> get filteredProducts => _filteredProducts;
  List<ProductModel> get featuredProducts =>
      _products.where((p) => p.isFeatured).toList();
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  String get sortBy => _sortBy;

  ProductProvider() {
    loadProducts();
  }

  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 800));
    _products = List.from(MockDataService.products);
    _applyFilters();
    _isLoading = false;
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
  }

  void setSortBy(String sort) {
    _sortBy = sort;
    _applyFilters();
  }

  void setFilters({
    double minPrice = 0,
    double maxPrice = 10000,
    String condition = '',
  }) {
    _minPrice = minPrice;
    _maxPrice = maxPrice;
    _selectedCondition = condition;
    _applyFilters();
  }

  void toggleFavorite(String productId) {
    final idx = _products.indexWhere((p) => p.id == productId);
    if (idx != -1) {
      _products[idx].isFavorited = !_products[idx].isFavorited;
      notifyListeners();
    }
  }

  ProductModel? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  List<ProductModel> getProductsBySeller(String sellerId) {
    return _products.where((p) => p.sellerId == sellerId).toList();
  }

  List<ProductModel> get savedProducts =>
      _products.where((p) => p.isFavorited).toList();

  void _applyFilters() {
    var results = List<ProductModel>.from(_products);

    if (_searchQuery.isNotEmpty) {
      results = results
          .where((p) =>
              p.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.category.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    if (_selectedCategory != 'All') {
      results = results.where((p) => p.category == _selectedCategory).toList();
    }

    results = results
        .where((p) => p.price >= _minPrice && p.price <= _maxPrice)
        .toList();

    if (_selectedCondition.isNotEmpty) {
      results = results.where((p) => p.condition == _selectedCondition).toList();
    }

    switch (_sortBy) {
      case 'Newest':
        results.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case 'Price: Low to High':
        results.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price: High to Low':
        results.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Most Popular':
        results.sort((a, b) => b.viewCount.compareTo(a.viewCount));
        break;
    }

    _filteredProducts = results;
    notifyListeners();
  }
}

class AppConstants {
  // App Info
  static const String appName = 'TradeHub';
  static const String appTagline = 'Buy & Sell with Confidence';

  // Categories
  static const List<String> categories = [
    'All',
    'Electronics',
    'Fashion',
    'Vehicles',
    'Furniture',
    'Books',
    'Sports',
    'Home & Garden',
    'Toys',
    'Music',
    'Art',
    'Collectibles',
  ];

  static const List<String> conditions = [
    'Brand New',
    'Like New',
    'Good',
    'Fair',
    'For Parts',
  ];

  static const List<String> paymentMethods = [
    'Credit/Debit Card',
    'Digital Wallet',
    'Cash on Delivery',
    'Bank Transfer',
  ];

  // Category icons (using material icon code points)
  static const Map<String, int> categoryIcons = {
    'All': 0xe59b,
    'Electronics': 0xe1b1,
    'Fashion': 0xe40d,
    'Vehicles': 0xe531,
    'Furniture': 0xe462,
    'Books': 0xe3f7,
    'Sports': 0xef44,
    'Home & Garden': 0xe318,
    'Toys': 0xe332,
    'Music': 0xe405,
    'Art': 0xe060,
    'Collectibles': 0xe548,
  };
}

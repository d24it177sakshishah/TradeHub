import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/mock_data_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 1200));
    _currentUser = MockDataService.users.first;
    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 1500));
    _currentUser = UserModel(
      id: 'u_new',
      name: name,
      email: email,
      avatarUrl: 'https://i.pravatar.cc/150?img=65',
      bio: 'New to TradeHub. Happy buying & selling!',
      location: 'United States',
      rating: 0.0,
      reviewCount: 0,
      listingCount: 0,
      salesCount: 0,
      isVerified: false,
      joinedAt: DateTime.now(),
    );
    _isLoading = false;
    notifyListeners();
    return true;
  }

  void updateProfile({
    String? name,
    String? bio,
    String? location,
    String? avatarUrl,
  }) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        name: name,
        bio: bio,
        location: location,
        avatarUrl: avatarUrl,
      );
      notifyListeners();
    }
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}

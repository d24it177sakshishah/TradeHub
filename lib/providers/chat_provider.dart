import 'package:flutter/foundation.dart';
import '../models/message.dart';
import '../services/mock_data_service.dart';

class ChatProvider extends ChangeNotifier {
  List<ConversationModel> _conversations = [];
  final Map<String, List<MessageModel>> _messages = {};
  bool _isLoading = false;

  List<ConversationModel> get conversations => _conversations;
  bool get isLoading => _isLoading;

  int get totalUnread =>
      _conversations.fold(0, (sum, c) => sum + c.unreadCount);

  Future<void> loadConversations(String userId) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 600));
    _conversations = MockDataService.getConversations(userId);
    _isLoading = false;
    notifyListeners();
  }

  List<MessageModel> getMessages(String conversationId) {
    if (!_messages.containsKey(conversationId)) {
      _messages[conversationId] =
          MockDataService.getMessages(conversationId);
    }
    return _messages[conversationId]!;
  }

  Future<void> sendMessage({
    required String conversationId,
    required String senderId,
    required String receiverId,
    required String content,
  }) async {
    final msg = MessageModel(
      id: 'm_${DateTime.now().millisecondsSinceEpoch}',
      senderId: senderId,
      receiverId: receiverId,
      content: content,
      timestamp: DateTime.now(),
      isRead: false,
    );
    _messages[conversationId] ??= [];
    _messages[conversationId]!.add(msg);

    final idx = _conversations.indexWhere((c) => c.id == conversationId);
    if (idx != -1) {
      final old = _conversations[idx];
      _conversations[idx] = ConversationModel(
        id: old.id,
        otherUserId: old.otherUserId,
        otherUserName: old.otherUserName,
        otherUserAvatarUrl: old.otherUserAvatarUrl,
        lastMessage: content,
        lastMessageTime: DateTime.now(),
        unreadCount: 0,
        productId: old.productId,
        productTitle: old.productTitle,
        productImageUrl: old.productImageUrl,
      );
    } else {
      final otherUser = MockDataService.users.firstWhere(
        (u) => u.id == receiverId,
        orElse: () => MockDataService.users.first
      );
      _conversations.insert(0, ConversationModel(
        id: conversationId,
        otherUserId: receiverId,
        otherUserName: otherUser.name,
        otherUserAvatarUrl: otherUser.avatarUrl,
        lastMessage: content,
        lastMessageTime: DateTime.now(),
        unreadCount: 0,
      ));
    }
    notifyListeners();
  }

  void markAsRead(String conversationId) {
    final idx = _conversations.indexWhere((c) => c.id == conversationId);
    if (idx != -1) {
      final old = _conversations[idx];
      _conversations[idx] = ConversationModel(
        id: old.id,
        otherUserId: old.otherUserId,
        otherUserName: old.otherUserName,
        otherUserAvatarUrl: old.otherUserAvatarUrl,
        lastMessage: old.lastMessage,
        lastMessageTime: old.lastMessageTime,
        unreadCount: 0,
        productId: old.productId,
        productTitle: old.productTitle,
        productImageUrl: old.productImageUrl,
      );
      notifyListeners();
    }
  }
}

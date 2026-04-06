import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../providers/chat_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/chat_bubble.dart';
import '../../services/mock_data_service.dart';
import '../../models/message.dart';

class ChatRoomScreen extends StatefulWidget {
  final String userId;
  const ChatRoomScreen({super.key, required this.userId});

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  final _msgCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  String _formatTime(DateTime t) {
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _sendMessage(String convId) {
    if (_msgCtrl.text.trim().isEmpty) return;
    final me = context.read<AuthProvider>().currentUser;
    if (me == null) return;
    context.read<ChatProvider>().sendMessage(
          conversationId: convId,
          senderId: me.id,
          receiverId: widget.userId,
          content: _msgCtrl.text.trim(),
        );
    _msgCtrl.clear();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final chat = context.watch<ChatProvider>();
    final me = context.watch<AuthProvider>().currentUser;
    
    // Attempt to find existing conversation ID dynamically
    final existingConv = chat.conversations.firstWhere(
      (c) => c.otherUserId == widget.userId,
      orElse: () => ConversationModel(
        id: 'new_c_${widget.userId}', 
        otherUserId: widget.userId, 
        otherUserName: '', 
        otherUserAvatarUrl: '', 
        lastMessage: '', 
        lastMessageTime: DateTime.now(), 
        unreadCount: 0
      )
    );
    final convId = existingConv.id;
    
    final messages = chat.getMessages(convId);
    final other = MockDataService.users
        .where((u) => u.id == widget.userId)
        .firstOrNull;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppTheme.textPrimary, size: 18),
        ),
        title: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: other != null
                      ? NetworkImage(other.avatarUrl)
                      : null,
                  backgroundColor: AppTheme.surfaceVariant,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppTheme.accent,
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: AppTheme.surface, width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  other?.name ?? 'Seller',
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Text(
                  'Online',
                  style: TextStyle(color: AppTheme.accent, fontSize: 11),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.phone_outlined, color: AppTheme.textSecondary),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.videocam_outlined, color: AppTheme.textSecondary),
          ),
        ],
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.divider),
        ),
      ),

      body: Column(
        children: [
          // Quick replies
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                'Is this still available?',
                'Can you do \$___?',
                'Can we meet locally?',
                'More photos?',
              ].map((q) => GestureDetector(
                onTap: () {
                  _msgCtrl.text = q;
                  setState(() {});
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.divider),
                  ),
                  child: Text(q,
                      style: const TextStyle(
                          color: AppTheme.textSecondary, fontSize: 12)),
                ),
              )).toList(),
            ),
          ),

          // Messages list
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final msg = messages[i];
                final isMine = msg.senderId == me?.id;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ChatBubble(
                    message: msg.content,
                    isMine: isMine,
                    time: _formatTime(msg.timestamp),
                    isRead: msg.isRead,
                  ),
                );
              },
            ),
          ),

          // Input bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              border: const Border(top: BorderSide(color: AppTheme.divider)),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.add_circle_outline_rounded,
                      color: AppTheme.textMuted),
                ),
                Expanded(
                  child: TextField(
                    controller: _msgCtrl,
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(
                        color: AppTheme.textPrimary, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      filled: true,
                      fillColor: AppTheme.surfaceVariant,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.emoji_emotions_outlined,
                            color: AppTheme.textMuted, size: 20),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _sendMessage(convId),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: _msgCtrl.text.isNotEmpty
                          ? AppTheme.primaryGradient
                          : null,
                      color: _msgCtrl.text.isEmpty
                          ? AppTheme.surfaceVariant
                          : null,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.send_rounded,
                      color: _msgCtrl.text.isNotEmpty
                          ? Colors.white
                          : AppTheme.textMuted,
                      size: 20,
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

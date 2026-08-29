import 'package:flutter/material.dart';
import 'home_screen.dart';

/// Model representing a single chat message
class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

/// Interactive Customer Care & Help Chat Screen
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  static const Color _backgroundColor = Color(0xFFE6F2EF);
  static const Color _primaryDark = Color(0xFF182232);
  static const Color _accentTeal = Color(0xFF0096A5);
  static const Color _cardBg = Colors.white;

  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isBotTyping = false;

  late final List<ChatMessage> _messages;

  // Quick help action chips
  final List<String> _quickTopics = const [
    '📦 Track my order',
    '🔄 Return & Exchange',
    '💳 Payment & Refund',
    '🚚 Delivery delay',
    '👤 Talk to Agent',
    '🏷️ Offers & Coupons',
  ];

  @override
  void initState() {
    super.initState();
    _messages = [
      ChatMessage(
        id: '1',
        text: 'Hi Aman! 👋 Welcome to Mini Meesho Customer Support. How can we help you today?',
        isUser: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      ChatMessage(
        id: '2',
        text: 'You can tap any quick topic above or type your question below. We are here 24x7 to assist you.',
        isUser: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
      ),
    ];
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage(String text) {
    final cleanText = text.trim();
    if (cleanText.isEmpty) return;

    _messageController.clear();

    setState(() {
      _messages.add(
        ChatMessage(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: cleanText,
          isUser: true,
          timestamp: DateTime.now(),
        ),
      );
      _isBotTyping = true;
    });

    _scrollToBottom();

    // Trigger automated smart response after a brief realistic typing delay
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;

      final botReply = _getAutomatedReply(cleanText);

      setState(() {
        _isBotTyping = false;
        _messages.add(
          ChatMessage(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            text: botReply,
            isUser: false,
            timestamp: DateTime.now(),
          ),
        );
      });

      _scrollToBottom();
    });
  }

  String _getAutomatedReply(String userQuery) {
    final query = userQuery.toLowerCase();

    if (query.contains('track') || query.contains('order')) {
      return 'Your recent order for "Crated hay t-shirt" (Order #ATS-ORD-88210) is currently Out for Delivery! Expected delivery today by 6:00 PM.';
    } else if (query.contains('return') || query.contains('exchange')) {
      return 'You can return or exchange any item within 7 days of delivery. Go to your Order Details screen and tap "Return Product" to initiate a pickup.';
    } else if (query.contains('payment') || query.contains('refund')) {
      return 'All refunds are automatically credited back to your original payment method or UPI ID within 24 to 48 business hours after inspection.';
    } else if (query.contains('delivery') || query.contains('delay')) {
      return 'We apologize for any delay! Courier partner is expediting your shipment. Live updates are synced on your Order Tracking screen.';
    } else if (query.contains('agent') || query.contains('human')) {
      return 'Connecting you to a live support executive... Executive Neha Sharma has joined this chat. How may I help you, Aman?';
    } else if (query.contains('offer') || query.contains('coupon')) {
      return 'Use coupon code "MEESHO30" at checkout to get 30% OFF on all fashion and apparel orders today!';
    } else {
      return 'Thank you for reaching out! We have received your query: "$userQuery". Our team is reviewing this and will respond shortly.';
    }
  }

  void _showCallHelplineDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: const [
            Icon(Icons.phone_in_talk_rounded, color: _accentTeal),
            SizedBox(width: 8),
            Text(
              'Call Support',
              style: TextStyle(
                color: _primaryDark,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Toll-Free Customer Care Number:',
              style: TextStyle(color: Color(0xFF64748B), fontSize: 13.5),
            ),
            SizedBox(height: 8),
            Text(
              '1800-123-4567',
              style: TextStyle(
                color: _primaryDark,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Mon - Sat: 9:00 AM to 7:00 PM',
              style: TextStyle(color: Color(0xFF64748B), fontSize: 12.5),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close', style: TextStyle(color: Color(0xFF64748B))),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryDark,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Calling Helpline: 1800-123-4567...'),
                  backgroundColor: _accentTeal,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            icon: const Icon(Icons.call, size: 18),
            label: const Text('Dial Now'),
          ),
        ],
      ),
    );
  }

  void _showAttachmentSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Attach Document / Photo',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: _primaryDark,
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined, color: _accentTeal),
              title: const Text('Take Photo of Product / Parcel'),
              onTap: () {
                Navigator.pop(ctx);
                _sendMessage('📷 [Uploaded Parcel Photo]');
              },
            ),
            ListTile(
              leading: const Icon(Icons.image_outlined, color: _accentTeal),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(ctx);
                _sendMessage('🖼️ [Uploaded Screenshot / Invoice]');
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Top Custom App Bar
            _buildAppBar(),

            // 2. Quick Help Action Chips
            _buildQuickTopicsBar(),

            const Divider(height: 1, color: Color(0xFFCBD5E1)),

            // 3. Scrollable Message Bubbles
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                physics: const BouncingScrollPhysics(),
                itemCount: _messages.length + (_isBotTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (_isBotTyping && index == _messages.length) {
                    return _buildTypingIndicator();
                  }
                  final msg = _messages[index];
                  return _buildMessageBubble(msg);
                },
              ),
            ),

            // 4. Bottom Input Bar
            _buildInputBar(),
          ],
        ),
      ),
    );
  }

  /// Top App Bar with Agent Profile and Call Action
  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      color: Colors.white.withValues(alpha: 0.8),
      child: Row(
        children: [
          // Back Button
          IconButton(
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              }
            },
            icon: const Icon(
              Icons.chevron_left_rounded,
              size: 36,
              color: _primaryDark,
            ),
            splashRadius: 24,
          ),

          // Agent Avatar with Online Green Dot
          Stack(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: Color(0xFFD6EDE7),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(
                    Icons.support_agent_rounded,
                    color: _accentTeal,
                    size: 26,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: const Color(0xFF22C55E), // Online green
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 12),

          // Agent Name & Status
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Mini Meesho Support',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _primaryDark,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Online • Replies in ~2m',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF16A34A),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Call Helpline Button
          IconButton(
            onPressed: _showCallHelplineDialog,
            icon: const Icon(
              Icons.phone_outlined,
              color: _primaryDark,
              size: 22,
            ),
            tooltip: 'Call Support',
            splashRadius: 22,
          ),
        ],
      ),
    );
  }

  /// Horizontal scrolling chips for quick queries
  Widget _buildQuickTopicsBar() {
    return Container(
      height: 48,
      color: Colors.white.withValues(alpha: 0.5),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        physics: const BouncingScrollPhysics(),
        itemCount: _quickTopics.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final topic = _quickTopics[index];
          return GestureDetector(
            onTap: () => _sendMessage(topic),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _accentTeal.withValues(alpha: 0.4)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x08000000),
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  topic,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: _primaryDark,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Individual Message Bubble
  Widget _buildMessageBubble(ChatMessage msg) {
    final timeFormatted =
        '${msg.timestamp.hour.toString().padLeft(2, '0')}:${msg.timestamp.minute.toString().padLeft(2, '0')}';

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment:
            msg.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Bot Avatar for incoming messages
          if (!msg.isUser) ...[
            Container(
              width: 28,
              height: 28,
              margin: const EdgeInsets.only(right: 8, bottom: 2),
              decoration: const BoxDecoration(
                color: _accentTeal,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.support_agent_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],

          // Bubble Container
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.76,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: msg.isUser ? _primaryDark : _cardBg,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(msg.isUser ? 16 : 4),
                  bottomRight: Radius.circular(msg.isUser ? 4 : 16),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0A000000),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: msg.isUser
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  Text(
                    msg.text,
                    style: TextStyle(
                      fontSize: 14,
                      color: msg.isUser ? Colors.white : const Color(0xFF1E293B),
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    timeFormatted,
                    style: TextStyle(
                      fontSize: 10.5,
                      color: msg.isUser
                          ? Colors.white.withValues(alpha: 0.6)
                          : const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Typing indicator animation bubble
  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            margin: const EdgeInsets.only(right: 8),
            decoration: const BoxDecoration(
              color: _accentTeal,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.support_agent_rounded,
              color: Colors.white,
              size: 16,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: _accentTeal,
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  'Support is typing...',
                  style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Bottom Text Input Bar
  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Attachment Button
          IconButton(
            onPressed: _showAttachmentSheet,
            icon: const Icon(
              Icons.attach_file_rounded,
              color: Color(0xFF64748B),
              size: 24,
            ),
            splashRadius: 22,
          ),

          // Text Field
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: _messageController,
                textInputAction: TextInputAction.send,
                onSubmitted: _sendMessage,
                style: const TextStyle(fontSize: 14, color: _primaryDark),
                decoration: const InputDecoration(
                  hintText: 'Type your question...',
                  hintStyle: TextStyle(fontSize: 13.5, color: Color(0xFF94A3B8)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Send Button
          GestureDetector(
            onTap: () => _sendMessage(_messageController.text),
            child: Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: _primaryDark,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

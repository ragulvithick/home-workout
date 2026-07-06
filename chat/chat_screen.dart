import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:home_app/calling/call_service.dart';
import 'package:home_app/calling/call_screen.dart';

class ChatScreen extends StatefulWidget {
  final String otherUserId;
  final String otherUserName;

  const ChatScreen({
    super.key,
    required this.otherUserId,
    required this.otherUserName,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();
  late String _chatId;
  late String _currentUserId;
  final CallService _callService = CallService();

  Future<void> _initiateCall(bool isVideo) async {
    final channelName = "chat_$_chatId";
    
    // Start call in Firestore
    await _callService.startCall(
      channelName: channelName,
      callerId: _currentUserId,
      calleeId: widget.otherUserId,
      callType: isVideo ? 'video' : 'audio',
    );

    if (!mounted) return;

    // Navigate to CallScreen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CallScreen(
          channelName: channelName,
          otherUserName: widget.otherUserName,
          isVideoCall: isVideo,
          isCaller: true,
          token: AGORA_TEMP_TOKEN.isNotEmpty ? AGORA_TEMP_TOKEN : null,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
    // Compute chatId by sorting current and other user's UIDs
    final list = [_currentUserId, widget.otherUserId]..sort();
    _chatId = list.join('_');
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    _messageController.clear();
    _focusNode.unfocus();

    final messagesRef = FirebaseFirestore.instance
        .collection('chats')
        .doc(_chatId)
        .collection('messages');

    final parentChatRef = FirebaseFirestore.instance.collection('chats').doc(_chatId);

    // Save message doc
    await messagesRef.add({
      'senderId': _currentUserId,
      'text': text,
      'timestamp': FieldValue.serverTimestamp(),
    });

    // Update parent chat doc
    await parentChatRef.set({
      'users': [_currentUserId, widget.otherUserId],
      'lastMessage': text,
      'lastUpdated': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> _deleteForMe(String messageId) async {
    try {
      await FirebaseFirestore.instance
          .collection('chats')
          .doc(_chatId)
          .collection('messages')
          .doc(messageId)
          .update({
        'deletedFor': FieldValue.arrayUnion([_currentUserId]),
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting message: $e')),
        );
      }
    }
  }

  Future<void> _deleteForEveryone(String messageId) async {
    try {
      await FirebaseFirestore.instance
          .collection('chats')
          .doc(_chatId)
          .collection('messages')
          .doc(messageId)
          .update({
        'text': 'This message was deleted',
        'isDeletedForEveryone': true,
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting message: $e')),
        );
      }
    }
  }

  void _showDeleteOptions(
    BuildContext context,
    DocumentSnapshot doc,
    bool isMe,
    bool isDeletedForEveryone,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 40),
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E293B) : Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    color: Colors.redAccent,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Delete Message?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Choose how you want to delete this message.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? Colors.white60 : Colors.black54,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _deleteForMe(doc.id);
                  },
                  icon: const Icon(Icons.person_outline, size: 20),
                  label: const Text('Delete for me'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? Colors.white10 : Colors.grey.shade100,
                    foregroundColor: isDark ? Colors.white : Colors.black87,
                    elevation: 0,
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                if (isMe && !isDeletedForEveryone) ...[
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      _deleteForEveryone(doc.id);
                    },
                    icon: const Icon(Icons.group_outlined, size: 20),
                    label: const Text('Delete for everyone'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      color: isDark ? Colors.white38 : Colors.black38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCallHistoryBubble(
    BuildContext context,
    String callType,
    String callStatus,
    int durationSeconds,
    Timestamp? timestamp,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    IconData iconData = callType == 'video' ? Icons.videocam : Icons.phone;
    Color iconColor = Colors.grey;
    String statusText = "";

    if (callStatus == 'completed') {
      iconColor = Colors.green;
      final minutes = (durationSeconds ~/ 60).toString().padLeft(2, '0');
      final seconds = (durationSeconds % 60).toString().padLeft(2, '0');
      statusText = "${callType == 'video' ? 'Video call' : 'Audio call'} ($minutes:$seconds)";
    } else if (callStatus == 'declined') {
      iconColor = Colors.orange;
      statusText = "Call declined";
    } else {
      iconColor = Colors.red;
      statusText = "Missed call";
    }

    final timeString = timestamp != null
        ? DateFormat('hh:mm a').format(timestamp.toDate())
        : 'Just now';

    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.04),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(iconData, color: iconColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  statusText,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              timeString,
              style: TextStyle(
                color: isDark ? Colors.white38 : Colors.black38,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final secondaryTextColor = isDark ? Colors.white60 : Colors.black54;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(widget.otherUserId)
              .snapshots(),
          builder: (context, snapshot) {
            final data = snapshot.data?.data() as Map<String, dynamic>?;
            final imageUrl = data != null ? data['imageUrl'] as String? : null;
            final name = data != null ? data['name'] as String? ?? widget.otherUserName : widget.otherUserName;

            final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';
            final avatarBg = Colors.cyan.shade500;

            return Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: avatarBg,
                  backgroundImage: imageUrl != null && imageUrl.isNotEmpty
                      ? MemoryImage(base64Decode(imageUrl))
                      : null,
                  child: imageUrl == null || imageUrl.isEmpty
                      ? Text(
                          initial,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const Text(
                      'Online',
                      style: TextStyle(fontSize: 12, color: Colors.greenAccent),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
        elevation: 0,
        backgroundColor: Theme.of(context).cardColor,
        foregroundColor: textColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.phone, color: Colors.cyan),
            onPressed: () => _initiateCall(false),
            tooltip: 'Voice Call',
          ),
          IconButton(
            icon: const Icon(Icons.videocam, color: Colors.cyan),
            onPressed: () => _initiateCall(true),
            tooltip: 'Video Call',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Message stream
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('chats')
                  .doc(_chatId)
                  .collection('messages')
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Error loading messages: ${snapshot.error}',
                      style: TextStyle(color: textColor),
                    ),
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.cyan),
                  );
                }

                final docs = snapshot.data?.docs ?? [];

                // Filter out messages deleted "for me"
                final filteredDocs = docs.where((doc) {
                  final data = doc.data() as Map<String, dynamic>?;
                  final deletedFor = data != null && data['deletedFor'] != null
                      ? List<String>.from(data['deletedFor'] as Iterable)
                      : <String>[];
                  return !deletedFor.contains(_currentUserId);
                }).toList();

                if (filteredDocs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.chat_bubble_outline,
                          size: 48,
                          color: isDark ? Colors.white30 : Colors.black26,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No messages yet. Say hi! 👋',
                          style: TextStyle(color: secondaryTextColor),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  controller: _scrollController,
                  reverse: true,
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredDocs.length,
                  itemBuilder: (context, index) {
                    final doc = filteredDocs[index];
                    final data = doc.data() as Map<String, dynamic>?;
                    final text = doc.get('text') as String? ?? '';
                    final senderId = doc.get('senderId') as String? ?? '';
                    final Timestamp? timestamp = doc.get('timestamp') as Timestamp?;
                    final isMe = senderId == _currentUserId;

                    final isDeletedForEveryone = data != null && data['isDeletedForEveryone'] == true;

                    // Inline Call history bubble check
                    final messageType = data != null ? data['messageType'] as String? : null;
                    if (messageType == 'call') {
                      final callType = data?['callType'] as String? ?? 'video';
                      final callStatus = data?['callStatus'] as String? ?? 'completed';
                      final durationSeconds = data?['durationSeconds'] as int? ?? 0;
                      
                      return _buildCallHistoryBubble(context, callType, callStatus, durationSeconds, timestamp);
                    }

                    // Message bubbles design
                    final bubbleBg = isDeletedForEveryone
                        ? Colors.transparent
                        : (isMe
                            ? (isDark ? Colors.cyan.shade700 : Colors.cyan.shade500)
                            : (isDark ? Colors.grey.shade800 : Colors.grey.shade300));

                    final border = isDeletedForEveryone
                        ? Border.all(color: isDark ? Colors.white24 : Colors.black12)
                        : null;

                    final textStyle = TextStyle(
                      color: isDeletedForEveryone
                          ? (isDark ? Colors.white38 : Colors.black38)
                          : (isMe ? Colors.white : (isDark ? Colors.white : Colors.black87)),
                      fontSize: 16,
                      fontStyle: isDeletedForEveryone ? FontStyle.italic : FontStyle.normal,
                    );

                    final timeString = timestamp != null
                        ? DateFormat('hh:mm a').format(timestamp.toDate())
                        : 'Just now';

                    return Align(
                      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: GestureDetector(
                        onLongPress: () => _showDeleteOptions(
                          context,
                          doc,
                          isMe,
                          isDeletedForEveryone,
                        ),
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: bubbleBg,
                            border: border,
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(16),
                              topRight: const Radius.circular(16),
                              bottomLeft: isMe ? const Radius.circular(16) : Radius.zero,
                              bottomRight: isMe ? Radius.zero : const Radius.circular(16),
                            ),
                          ),
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.75,
                          ),
                          child: Column(
                            crossAxisAlignment:
                                isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                text,
                                style: textStyle,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                timeString,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: isMe
                                      ? Colors.white70
                                      : (isDark ? Colors.white60 : Colors.black45),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // Message Input Panel
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white10 : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: TextField(
                        controller: _messageController,
                        focusNode: _focusNode,
                        style: TextStyle(color: textColor),
                        textCapitalization: TextCapitalization.sentences,
                        decoration: const InputDecoration(
                          hintText: 'Type a message...',
                          hintStyle: TextStyle(color: Colors.grey),
                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _sendMessage,
                    child: const CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.cyan,
                      child: Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 20,
                      ),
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
}

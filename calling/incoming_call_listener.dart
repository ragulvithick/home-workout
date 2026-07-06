import 'dart:async';
import 'package:flutter/material.dart';
import 'package:home_app/calling/call_service.dart';
import 'package:home_app/calling/call_screen.dart';

class IncomingCallListener extends StatefulWidget {
  final String currentUserId;
  final Widget child;

  const IncomingCallListener({
    super.key,
    required this.currentUserId,
    required this.child,
  });

  @override
  State<IncomingCallListener> createState() => _IncomingCallListenerState();
}

class _IncomingCallListenerState extends State<IncomingCallListener> {
  final CallService _callService = CallService();
  StreamSubscription? _incomingCallSub;
  
  bool _isDialogShowing = false;
  String? _activeCallChannel;

  @override
  void initState() {
    super.initState();
    _subscribeToIncomingCalls();
  }

  void _subscribeToIncomingCalls() {
    if (widget.currentUserId.isEmpty) return;

    _incomingCallSub = _callService.listenForIncomingCalls(widget.currentUserId).listen((snapshot) {
      if (snapshot.docs.isEmpty) {
        // If the call dialog is showing but there are no active ringing calls (e.g. caller hung up), close the dialog.
        if (_isDialogShowing && Navigator.canPop(context)) {
          Navigator.pop(context);
          setState(() {
            _isDialogShowing = false;
            _activeCallChannel = null;
          });
        }
        return;
      }

      // There is an incoming call request
      final callDoc = snapshot.docs.first;
      final data = callDoc.data() as Map<String, dynamic>;
      final channelName = data['channelName'] as String;
      final callerName = data['callerName'] as String? ?? 'Someone';
      final callType = data['callType'] as String? ?? 'video';

      if (_isDialogShowing) {
        // Already showing dialog for this active call
        if (_activeCallChannel == channelName) return;
        return;
      }

      setState(() {
        _isDialogShowing = true;
        _activeCallChannel = channelName;
      });

      _showIncomingCallDialog(channelName, callerName, callType);
    });
  }

  void _showIncomingCallDialog(String channelName, String callerName, String callType) {
    showDialog(
      context: context,
      barrierDismissible: false, // Non-dismissible by clicking outside
      builder: (dialogContext) {
        final isDark = Theme.of(dialogContext).brightness == Brightness.dark;
        final isVideo = callType == 'video';
        
        return PopScope(
          canPop: false, // Prevent dismissing via back button on Android
          child: Dialog(
            backgroundColor: isDark ? const Color(0xFF1E1E2C) : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.cyan.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isVideo ? Icons.videocam : Icons.phone,
                      color: Colors.cyan,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    isVideo ? "Incoming Video Call" : "Incoming Voice Call",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    callerName,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    children: [
                      // Decline button
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _declineCall(channelName, dialogContext),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.redAccent, width: 1.5),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            "Decline",
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Accept button
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _acceptCall(channelName, callType, callerName, dialogContext),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            "Accept",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ).then((_) {
      if (mounted) {
        setState(() {
          _isDialogShowing = false;
          _activeCallChannel = null;
        });
      }
    });
  }

  Future<void> _acceptCall(String channelName, String callType, String callerName, BuildContext dialogContext) async {
    final dialogNavigator = Navigator.of(dialogContext);
    final rootNavigator = Navigator.of(context);

    // 1. Update status to accepted in Firestore
    await _callService.updateCallStatus(channelName, 'accepted');
    
    // 2. Close the dialog
    if (dialogNavigator.canPop()) {
      dialogNavigator.pop();
    }
    
    // 3. Navigate to CallScreen
    if (mounted) {
      rootNavigator.push(
        MaterialPageRoute(
          builder: (context) => CallScreen(
            channelName: channelName,
            otherUserName: callerName,
            isVideoCall: callType == 'video',
            isCaller: false,
            token: AGORA_TEMP_TOKEN.isNotEmpty ? AGORA_TEMP_TOKEN : null,
          ),
        ),
      );
    }
  }

  Future<void> _declineCall(String channelName, BuildContext dialogContext) async {
    final dialogNavigator = Navigator.of(dialogContext);

    // 1. Fetch call details to record declining in the chat before updating the status
    try {
      final doc = await _callService.listenToCallStatus(channelName).first;
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data != null) {
          final conversationId = channelName.replaceFirst("chat_", "");
          final callerId = data['callerId'] as String;
          final calleeId = data['calleeId'] as String;
          final callType = data['callType'] as String? ?? 'video';

          await _callService.addCallToChat(
            conversationId: conversationId,
            callerId: callerId,
            calleeId: calleeId,
            callType: callType,
            callStatus: 'declined',
            durationSeconds: 0,
          );
        }
      }
    } catch (e) {
      debugPrint("IncomingCallListener: Failed to log declined call history: $e");
    }

    // 2. Update status to declined in Firestore call document
    await _callService.updateCallStatus(channelName, 'declined');
    
    // 3. Close the dialog
    if (dialogNavigator.canPop()) {
      dialogNavigator.pop();
    }
  }

  @override
  void dispose() {
    _incomingCallSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

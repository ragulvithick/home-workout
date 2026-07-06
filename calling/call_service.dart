import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class CallService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Start a call by setting a document in the "calls" collection.
  // The document ID will be the channelName, which ensures unique active call per chat.
  Future<void> startCall({
    required String channelName,
    required String callerId,
    required String calleeId,
    required String callType, // "video" or "audio"
  }) async {
    String callerName = "User";
    try {
      final userDoc = await _db.collection('users').doc(callerId).get();
      if (userDoc.exists) {
        callerName = userDoc.data()?['name'] as String? ?? "User";
      }
    } catch (e) {
      debugPrint("CallService: Error fetching caller name: $e");
    }

    await _db.collection('calls').doc(channelName).set({
      'channelName': channelName,
      'callerId': callerId,
      'callerName': callerName,
      'calleeId': calleeId,
      'status': 'ringing',
      'callType': callType,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Update call status (e.g. accepted, declined, ended)
  Future<void> updateCallStatus(String channelName, String status) async {
    try {
      await _db.collection('calls').doc(channelName).update({
        'status': status,
      });
    } catch (e) {
      debugPrint("CallService: Error updating call status: $e");
    }
  }

  // Stream incoming calls for the current user (status is ringing)
  Stream<QuerySnapshot> listenForIncomingCalls(String currentUserId) {
    return _db
        .collection('calls')
        .where('calleeId', isEqualTo: currentUserId)
        .where('status', isEqualTo: 'ringing')
        .snapshots();
  }

  // Stream specific call document status changes
  Stream<DocumentSnapshot> listenToCallStatus(String channelName) {
    return _db.collection('calls').doc(channelName).snapshots();
  }

  // Write call history as an inline chat message
  Future<void> addCallToChat({
    required String conversationId,
    required String callerId,
    required String calleeId,
    required String callType,       // "video" or "audio"
    required String callStatus,     // "completed", "missed", "declined"
    required int durationSeconds,
  }) async {
    final textFallback = callType == 'video' ? 'Video Call' : 'Audio Call';
    await _db
        .collection('chats')
        .doc(conversationId)
        .collection('messages')
        .add({
      'senderId': callerId,
      'text': textFallback,
      'timestamp': FieldValue.serverTimestamp(),
      'messageType': 'call',
      'callType': callType,
      'callStatus': callStatus,
      'durationSeconds': durationSeconds,
    });

    // Also update parent chat doc for recent message preview in chat lists
    String lastMsg = "";
    if (callStatus == 'missed') {
      lastMsg = 'Missed ${callType} call';
    } else if (callStatus == 'declined') {
      lastMsg = 'Declined ${callType} call';
    } else {
      final minutes = (durationSeconds ~/ 60).toString().padLeft(2, '0');
      final seconds = (durationSeconds % 60).toString().padLeft(2, '0');
      lastMsg = '${callType == 'video' ? 'Video' : 'Audio'} call ($minutes:$seconds)';
    }

    await _db.collection('chats').doc(conversationId).set({
      'users': [callerId, calleeId],
      'lastMessage': lastMsg,
      'lastUpdated': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}

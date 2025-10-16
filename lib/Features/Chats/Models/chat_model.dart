import 'package:cloud_firestore/cloud_firestore.dart';

class ChatModel {
  final String id;
  final DateTime createdAt;
  final bool isGroup;
  final String name;
  final String? profile;
  final List<String> members;
  final LastMessage? lastMessage;
  final DateTime lastUpdated;

  ChatModel({
    required this.id,
    required this.createdAt,
    required this.isGroup,
    required this.name,
    this.profile,
    required this.members,
    this.lastMessage,
    required this.lastUpdated,
  });

  factory ChatModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    
    return ChatModel(
      id: doc.id,
      createdAt: (data['created_at'] as Timestamp).toDate(),
      isGroup: data['is_group'] ?? false,
      name: data['name'] ?? '',
      profile: data['profile'],
      members: List<String>.from(data['members'] ?? []),
      lastMessage: data['last_message'] != null 
          ? LastMessage.fromMap(data['last_message'])
          : null,
      lastUpdated: (data['last_updated'] as Timestamp).toDate(),
    );
  }
}

class LastMessage {
  final String message;
  final DateTime messageTime;
  final String senderId;

  LastMessage({
    required this.message,
    required this.messageTime,
    required this.senderId,
  });

  factory LastMessage.fromMap(Map<String, dynamic> map) {
    return LastMessage(
      message: map['message'] ?? '',
      messageTime: (map['message_time'] as Timestamp).toDate(),
      senderId: map['sender_id'] ?? '',
    );
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../Models/chat_model.dart';

class ChatListController extends GetxController {
  bool isChatListLoading = true;
  List<ChatModel> chatList = [];

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void onInit() {
    super.onInit();
    loadChats();
  }

  Future<void> loadChats() async {
    try {
      isChatListLoading = true;
      update();

      final currentUser = _auth.currentUser;
      if (currentUser == null) {
        print('User not authenticated');
        return;
      }

      // Load all chats from Firebase
      QuerySnapshot snapshot = await _firestore.collection('chats').orderBy('last_updated', descending: true).get();

      chatList =
          snapshot.docs.map((doc) {
            return ChatModel.fromFirestore(doc);
          }).toList();

      isChatListLoading = false;
      update();
    } catch (e) {
      print('Error loading chats: $e');
      isChatListLoading = false;
      update();
    }
  }

  String formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 7) {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}

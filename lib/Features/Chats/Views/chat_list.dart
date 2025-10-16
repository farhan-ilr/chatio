import 'dart:developer';

import 'package:chatio/Features/Chats/Controllers/chat_list_controller.dart';
import 'package:chatio/Features/Chats/Models/chat_model.dart';
import 'package:chatio/Settings/Constants/Colors.dart';
import 'package:chatio/Settings/Constants/strings.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatList extends StatefulWidget {
  const ChatList({super.key});

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
  ChatListController controller = Get.put(ChatListController());
  TextEditingController searchController = TextEditingController();
  bool isSearching = false;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatListController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: Color(0xFFF7F8FA),
          appBar: AppBar(
            elevation: 0,
            backgroundColor: primaryColor,
            title:
                isSearching
                    ? TextField(
                      controller: searchController,
                      autofocus: true,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(hintText: "Search chats...", hintStyle: TextStyle(color: Colors.white70), border: InputBorder.none),
                      onChanged: (value) {
                        // Add search logic here
                        setState(() {});
                      },
                    )
                    : Text("Chats", style: TextStyle(color: Colors.white, fontFamily: fontBold, fontSize: 20)),
            actions: [
              IconButton(
                icon: Icon(isSearching ? Icons.close : Icons.search),
                color: Colors.white,
                onPressed: () {
                  setState(() {
                    isSearching = !isSearching;
                    if (!isSearching) {
                      searchController.clear();
                    }
                  });
                },
              ),
              if (!isSearching)
                PopupMenuButton(
                  icon: Icon(Icons.more_vert, color: Colors.white),
                  itemBuilder:
                      (context) => [
                        PopupMenuItem(child: Text("New group"), value: 1),
                        PopupMenuItem(child: Text("New broadcast"), value: 2),
                        PopupMenuItem(child: Text("Settings"), value: 3),
                      ],
                ),
            ],
          ),
          body: StreamBuilder<QuerySnapshot>(
            stream:
                FirebaseFirestore.instance
                    .collection('chats')
                    .orderBy('last_updated', descending: true)
                    .where('members', arrayContains: FirebaseAuth.instance.currentUser?.uid)
                    .snapshots(),
            builder: (context, snapshot) {
              // Loading state
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(primaryColor)));
              }

              // Error state
              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                      SizedBox(height: 16),
                      Text("Something went wrong", style: TextStyle(fontFamily: fontBold, fontSize: 18, color: Colors.grey[800])),
                      SizedBox(height: 8),
                      Text(snapshot.error.toString(), style: TextStyle(fontFamily: fontRegular, fontSize: 14, color: Colors.grey[600]), textAlign: TextAlign.center),
                    ],
                  ),
                );
              }

              // Get chat documents
              final chatDocs = snapshot.data?.docs ?? [];

              // Empty state
              if (chatDocs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.chat_bubble_outline, size: 64, color: Colors.grey[400]),
                      SizedBox(height: 16),
                      Text("No chats yet", style: TextStyle(fontFamily: fontBold, fontSize: 18, color: Colors.grey[800])),
                      SizedBox(height: 8),
                      Text("Start a conversation with someone", style: TextStyle(fontFamily: fontRegular, fontSize: 14, color: Colors.grey[600])),
                    ],
                  ),
                );
              }

              // Chat list
              return RefreshIndicator(
                onRefresh: () async {
                  // StreamBuilder automatically refreshes, but we can add a delay for visual feedback
                  await Future.delayed(Duration(milliseconds: 500));
                },
                color: primaryColor,
                child: ListView.separated(
                  itemCount: chatDocs.length,
                  separatorBuilder: (context, index) => Padding(padding: EdgeInsets.only(left: 80), child: Divider(height: 1, thickness: 0.5, color: Colors.grey[300])),
                  itemBuilder: (context, index) {
                    final chat = ChatModel.fromFirestore(chatDocs[index]);
                    return _buildChatTile(chat);
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildChatTile(ChatModel chat) {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
    final timeText = chat.lastMessage != null ? _formatTime(chat.lastMessage!.messageTime) : _formatTime(chat.lastUpdated);

    return Container(
      color: Colors.white,
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        onTap: () {
          // Navigate to chat screen
          print('Tapped on chat: ${chat.name}');
        },
        leading: Stack(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(color: primaryColor, shape: BoxShape.circle),
              child: ClipOval(
                child:
                    chat.profile != null
                        ? Image.network(
                          chat.profile!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) {
                            return Center(
                              child: Text(chat.name.isNotEmpty ? chat.name[0].toUpperCase() : '?', style: TextStyle(fontSize: 24, fontFamily: fontBold, color: Colors.white)),
                            );
                          },
                        )
                        : Center(child: Text(chat.name.isNotEmpty ? chat.name[0].toUpperCase() : '?', style: TextStyle(fontSize: 24, fontFamily: fontBold, color: Colors.white))),
              ),
            ),
          ],
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: Text(chat.name, style: TextStyle(fontFamily: fontSemiBold, fontSize: 16, color: Colors.black87), overflow: TextOverflow.ellipsis)),
            Text(timeText, style: TextStyle(fontSize: 12, fontFamily: fontRegular, color: Colors.grey[600])),
          ],
        ),
        subtitle: Padding(
          padding: EdgeInsets.only(top: 2),
          child: Row(
            children: [
              // Message status indicators
              if (chat.lastMessage != null && chat.lastMessage!.senderId == currentUserId)
                Padding(padding: EdgeInsets.only(right: 4), child: Icon(Icons.done_all, size: 16, color: Colors.blue)),
              Expanded(
                child: Text(
                  chat.lastMessage?.message ?? "No messages yet",
                  style: TextStyle(fontFamily: fontRegular, fontSize: 14, color: Colors.grey[700]),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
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

import 'package:chatio/Features/Chats/Views/chat_list.dart';
import 'package:get/get.dart';

class DashBoardController extends GetxController{


  int selectedPageIndex = 0;


  List pages = [
    ChatList(),
    ChatList()
  ];

}
import 'package:flutter/material.dart';
import 'package:whats_app/home/model/chat_model.dart';
import 'package:whats_app/home/widget/custom_chat_widget.dart';

class UpdateScreen extends StatelessWidget {
  static const String routeName = 'update_screen';
  ChatModel? model;
  UpdateScreen({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF232D36),
      appBar: AppBar(
        backgroundColor: Color(0xFF232D36),
        toolbarHeight: 80,
        title: Text(
          'Updates',
          style: TextStyle(
              color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
        ),
        actions: [
          Icon(
            Icons.search,
            color: Colors.white,
          ),
          SizedBox(width: 12),
          Icon(
            Icons.camera_alt_outlined,
            color: Colors.white,
          ),
          SizedBox(width: 12),
          Icon(
            Icons.more_vert,
            color: Colors.white,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            CustomChatWidget(
                model: ChatModel(
                    name: 'My Status',
                    time: '',
                    description: 'Tap to add status',
                    image: 'assets/images/img_2.png')),
            Divider(
              color: Colors.grey,      // لون الخط
              thickness: 0.9,            // سُمك الخط
              indent: 20,              // مسافة من اليسار
              endIndent: 20,           // مسافة من اليمين
            ),
            SizedBox(height: 10,),
            CustomChatWidget(
                model: ChatModel(
                    name: 'Menna',
                    time: '',
                    description: '45 min ago',
                    image: 'assets/images/img_1.png')), CustomChatWidget(
                model: ChatModel(
                    name: 'Alaa',
                    time: '',
                    description: 'today at 10:00',
                    image: 'assets/images/img_5.png')), CustomChatWidget(
                model: ChatModel(
                    name: 'Basant',
                    time: '',
                    description: 'today at 7:30',
                    image: 'assets/images/img.png')), CustomChatWidget(
                model: ChatModel(
                    name: 'Dina',
                    time: '',
                    description: 'now',
                    image: 'assets/images/img_3.png'),)
          ],
        ),
      ),
    );
  }
}

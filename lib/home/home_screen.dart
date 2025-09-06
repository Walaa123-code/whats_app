import 'package:flutter/material.dart';
import 'package:whats_app/calls/call_screen.dart';
import 'package:whats_app/chat_screen.dart';
import 'package:whats_app/home/model/chat_model.dart';
import 'package:whats_app/home/widget/custom_chat_widget.dart';
import 'package:whats_app/updates/update-screen.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> screens = [
ChatScreen(),
    UpdateScreen(),
    CallScreen(),
  ];
  int currentIndex = 0;

  List<ChatModel> categoryChat = [
    ChatModel(name: 'Menna',
        time: '  2:20 pm',
        description: 'hello menna',
        image: 'assets/images/img.png'),
    ChatModel(name: 'Walaa',
        time: '        6:00 am',
        description: '4 photos',
        image: 'assets/images/img_1.png'),
    ChatModel(name: 'Flutter',
        time: '  yesterday',
        description: 'mobile app',
        image: 'assets/images/img_2.png'),
    ChatModel(name: 'Alaa',
        time: '7:10 am',
        description: 'reacted photo',
        image: 'assets/images/img_3.png'),
    ChatModel(name: 'Makka',
        time: '      10:25 am',
        description: 'Sticker',
        image: 'assets/images/img_4.png'),
    ChatModel(name: 'Malak',
        time: '         4:03 pm',
        description: '??',
        image: 'assets/images/img_5.png'),
    ChatModel(name: 'Aaesha',
        time: '7:10 am',
        description: 'reacted photo',
        image: 'assets/images/img_1.png'),
    ChatModel(name: 'Lolla',
        time: '          12:25 am',
        description: 'Sticker',
        image: 'assets/images/img.png'),
    ChatModel(name: 'Yasmin',
        time: '       6:05 pm',
        description: '??',
        image: 'assets/images/img_2.png'),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF232D36),

      drawer: Drawer(
        child: Column(
          children: [
            SizedBox(height: 100,),
            Image.asset('assets/images/img_2.png',
            height: 80,),
            SizedBox(height: 12,),
            Text('Dr. Christenfeld', style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold,
              color: Colors.black,

            ),),
            SizedBox(height: 10,),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {},
        backgroundColor: Colors.white,
        child: Icon(Icons.edit, color: Colors.teal,
          size: 30,),

      ),
      bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Color(0xFF232D36),
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.white,
          currentIndex: currentIndex,
          onTap: (value) {
            setState(() {
              currentIndex = value;
            }); //currentIndex = value;
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                Icons.chat,
                //  color: Colors.black,
              ),
              label: 'Chats',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.update,
                //  color: Colors.black,
              ),
              label: 'Updates',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.call,
              ),
              label: 'Call',
            ),
          ]),
      body: screens[currentIndex],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:whats_app/home/model/chat_model.dart';
import 'package:whats_app/home/widget/custom_chat_widget.dart';

class ChatScreen extends StatefulWidget {
  static const String routeName = 'home_screen';

  @override
  State<ChatScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<ChatScreen> {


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


      appBar: AppBar(
        backgroundColor: Color(0xFF232D36),
        toolbarHeight: 80,
        title: Text(
          'WhatsApp',
          style: TextStyle(
              color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
        ),
        actions: [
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

      floatingActionButton: FloatingActionButton(onPressed: () {},
        backgroundColor: Colors.white,
        child: Icon(Icons.edit, color: Colors.teal,
          size: 30,),

      ),
      body:   Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(

            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  style: const TextStyle(
                    color: Color(0xff9fa3ae),
                  ),
                  cursorColor: Color(0xff9fa3ae),
                  decoration: InputDecoration(
                    fillColor: Color(0xFF464A4E),
                    filled: true,
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                        borderSide: const BorderSide(
                          color: Color(0xFF464A4E),
                          width: 2,
                        )),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: const BorderSide(
                        color: Color(0xFF464A4E),
                        width: 2,
                      ),
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      size: 25,
                      color: Color(0xff9fa3ae),
                    ),
                    hintText: 'Ask Meta AI or Search',
                    hintStyle: const TextStyle(
                        color: Color(0xff9fa3ae),
                        fontSize: 17,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Expanded(
                child: ListView.builder(itemBuilder: (context, index) {
                  return CustomChatWidget(model: categoryChat[index]);
                },
                  itemCount: categoryChat.length,
                ),
              ),

            ]
        ),


      ),
      // bottomNavigationBar: BottomNavigationBar(
      //     backgroundColor: Color(0xFF232D36),
      //     selectedItemColor: Colors.teal,
      //     unselectedItemColor: Colors.white,
      //     currentIndex: currentIndex,
      //     onTap: (value) {
      //       setState(() {
      //         currentIndex = value;
      //       }); //currentIndex = value;
      //     },
      //     items: [
      //       BottomNavigationBarItem(
      //         icon: Icon(
      //           Icons.chat,
      //           //  color: Colors.black,
      //         ),
      //         label: 'Chats',
      //       ),
      //       BottomNavigationBarItem(
      //         icon: Icon(
      //           Icons.update,
      //           //  color: Colors.black,
      //         ),
      //         label: 'Updates',
      //       ),
      //       BottomNavigationBarItem(
      //         icon: Icon(
      //           Icons.call,
      //         ),
      //         label: 'Call',
      //       ),
      //     ]),
    );
  }
}

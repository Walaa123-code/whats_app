import 'package:flutter/material.dart';

class DetailsChat extends StatefulWidget {
  static const String routeName = 'details_chat';

  @override
  State<DetailsChat> createState() => _DetailsChatState();
}

class _DetailsChatState extends State<DetailsChat> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.transparent,
      // AppBar
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: const Color(0xFF1F2C34),
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage("assets/images/img.png"),
              radius: 18,
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Walaa Elsawi",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                Text("online",
                    style: TextStyle(fontSize: 13, color: Colors.white70)),
              ],
            )
          ],
        ),
        actions: [
          Icon(Icons.videocam, size: 28,
          color: Colors.white,),
          SizedBox(width: 15),
          Icon(Icons.call, size: 22, color: Colors.white,),
          SizedBox(width: 15),
          Icon(Icons.more_vert, color: Colors.white,),
          SizedBox(width: 10),
        ],
      ),

      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/img_7.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
            children: [
        // الرسائل
        Expanded(
        child: ListView(
            padding: EdgeInsets.all(10),
            children: [
              SizedBox(height: 8),
              buildMessage("Hello!", true),
              SizedBox(height: 8),
              buildMessage("Hello!", false),
              buildMessage(
                  "How Are You",
                  true),
              buildMessage("i am walaa flutter development", true),
              SizedBox(height: 8),
              buildMessage("what a great Content To learn Flutter", false),
            ],
          ),

    ),  // Input Field
    Container(
    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
    color: Color(0xFF1F2C34),
    child: Row(
    children: [
    Icon(Icons.emoji_emotions, color: Colors.grey),
    SizedBox(width: 5),
    Expanded(
    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Type a message",
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Icon(Icons.attach_file, color: Colors.grey),
                  SizedBox(width: 8),
                  Icon(Icons.camera_alt, color: Colors.grey),
                  SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: Color(0xFF128C7E),
                    child: Icon(Icons.mic, color: Colors.white),
                  )
                ],
              ),
            ),

        ])
      ),
    );
  }

  // فقاعات الرسائل النصية
  Widget buildMessage(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMe ? Color(0xFF168C4B) : Color(0xFF232D36),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(isMe ? 0 : 16),
            topRight: Radius.circular(isMe ? 16 : 0),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 15),
        ),
      ),
    );
  }

  // فقاعات الرسائل لو صورة
  Widget buildImageMessage(String imagePath, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isMe ? Color(0xFF168C4B) : Color(0xFF232D36),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(isMe ? 0 : 16),
            topRight: Radius.circular(isMe ? 16 : 0),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
        ),
        child: Image.asset(
          imagePath,
          height: 120,
          width: 100,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

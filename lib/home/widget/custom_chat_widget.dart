import 'package:flutter/material.dart';
import 'package:whats_app/details_chat.dart';

import '../model/chat_model.dart';

class CustomChatWidget extends StatelessWidget {
  ChatModel model;
CustomChatWidget({required this.model});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
      // هنا هتعملي النافيجيشن
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return DetailsChat();
      }
        // ممكن تبعتي الموديل عشان تستخدميه في الشاشة التانية
    ) );
    },
    child: Container(
      height: 90,
      child: Card(
        //borderOnForeground: true,
        color: Color(0xFF232D36),
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(model.image,
                height: 57,
                width: 55,
                fit: BoxFit.fill,),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(model.name, style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w400,
                      color: Colors.white
                  ),),
                  SizedBox(height: 4),
                  Text(model.description, style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w400,
                      color: Colors.grey
                  ),),
                ],
              ),
              SizedBox(width: 130),
              Padding(
                padding: const EdgeInsets.only(top:4 ),
                child: Text(model.time, style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w400,
                    color: Colors.grey
                ),),
              ),

            ],
          ),
        ),
      ),
        )
    );
  }
}

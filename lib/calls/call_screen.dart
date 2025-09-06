import 'package:flutter/material.dart';
import 'package:whats_app/calls/widget/call_item_widget.dart';
import 'package:whats_app/calls/widget/favorite_item_widget.dart';
import 'package:whats_app/calls/widget/selection_title_widget.dart';

class CallScreen extends StatelessWidget {
  static const String routeName = 'call_screen';
  const CallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFF232D36),
        appBar: AppBar(
          backgroundColor: Color(0xFF232D36),
          toolbarHeight: 80,
          title: Text(
            'Calls',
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
              Icons.more_vert,
              color: Colors.white,
            )
          ],
        ),
      body:  ListView(
      children: const [
      // Favorites reusable
      FavoriteItemWidget(),

      // Section Title
      SectionTitleWidget(title: "Recent"),

      // Calls reusable
      CallItemWidget(
        name: "Aaesha",
        time: "16 August, 7:59 am",
        isMissed: true,
        avatar: "https://via.placeholder.com/150",
      ),
      CallItemWidget(
        name: "Dina",
        time: "15 August, 12:05 am",
        isMissed: true,
        avatar: "https://via.placeholder.com/150",
      ),
      CallItemWidget(
        name: "Alaa",
        time: "14 August, 8:15 am",
        isMissed: false,
        isVideo: true,
        avatar: "https://via.placeholder.com/150",
      ),
      CallItemWidget(
        name: "Basant",
        time: "14 August, 6:58 am",
        isMissed: true,
        avatar: "https://via.placeholder.com/150",
      ),
        CallItemWidget(
          name: "Makka",
          time: "13 August, 7:54 am",
          isMissed: false,
          avatar: "https://via.placeholder.com/150",
        ),
        CallItemWidget(
          name: "Malak",
          time: "13 August, 6:59 am",
          isMissed: false,
          avatar: "https://via.placeholder.com/150",
        ),
        CallItemWidget(
          name: "Aaesha",
          time: "12 August, 11:07 pm",
          isMissed: true,
          avatar: "https://via.placeholder.com/150",
        ),
      ],
      ),
    );
  }
}




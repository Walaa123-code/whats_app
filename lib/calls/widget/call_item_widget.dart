import 'package:flutter/material.dart';

class CallItemWidget extends StatelessWidget {
  final String name;
  final String time;
  final bool isMissed;
  final String avatar;
  final bool isVideo;

  const CallItemWidget({
    super.key,
    required this.name,
    required this.time,
    required this.isMissed,
    required this.avatar,
    this.isVideo = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundImage: NetworkImage(avatar)),
      title: Text(
        name,
        style: TextStyle(
          color: isMissed ? Colors.red : Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(time, style: const TextStyle(color: Colors.grey)),
      trailing: Icon(
        isVideo ? Icons.videocam : Icons.call,
        color: Colors.white,
      ),
    );
  }
}


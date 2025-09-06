import 'package:flutter/material.dart';

class FavoriteItemWidget extends StatelessWidget {
  const FavoriteItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: Colors.green,
        child: Icon(Icons.favorite, color: Colors.black),
      ),
      title: const Text(
        "Add favorite",
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}

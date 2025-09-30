import 'package:flutter/material.dart';
import 'package:Kuis_124230022_B/data/game_data.dart';

class DetailPage extends StatelessWidget {
  final int index;
  const DetailPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Page")),
      body: Column(
        children: [
          Image.asset(gameList[index].gameImg[0]),
          Text(gameList[index].gameName),
          Text("Release Date: ${gameList[index].gamePublishDate}"),
          Text("Publisher : ${gameList[index].gamePublisher}"),
          Text("❤️ : ${gameList[index].totalLike}"),
        ],
      ),
    );
  }
}
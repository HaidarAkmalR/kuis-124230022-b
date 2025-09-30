import 'package:Kuis_124230022_B/ui/login_page.dart';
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
          Text("Desc: ${gameList[index].gameDesc}"),
          Text("Release Date: ${gameList[index].gamePublishDate}"),
          Text("Publisher : ${gameList[index].gamePublisher}"),
          Text("❤️ : ${gameList[index].totalLike}"),
        ],
      ),
    );
  }
}
class HomePage extends StatelessWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return LoginPage();
                  },
                ),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout_outlined),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Text("Selamat Datang $username"),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    return _gameModel(context, index);
                  },
                  itemCount: gameList.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _gameModel(context, int index) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return DetailPage(index: index);
            },
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255,255, 255),
          // border: Border.all(width: 1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              child: 
              Image.asset(gameList[index].gameImg[0]),
            ),
            Text(gameList[index].gameName),
            Text("Release Date: ${gameList[index].gamePublishDate}"),
            Text("Publisher : ${gameList[index].gamePublisher}"),
            Text("❤️ : ${gameList[index].totalLike}"),
          ],
        ),
      ),
    );
  }
}
// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class Listitems extends StatelessWidget {
  Listitems({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios),
        title: Text(
          "To-Do List",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
      ),

      // body: ListView(
      //   children: [
      //     ListTile(
      //       title: Text("Good Morning!"),
      //       subtitle: Text("Wake up at 6:00 am"),
      //       trailing: Icon(Icons.access_alarm_outlined),
      //     ),
      //     ListTile(
      //       title: Text("Go to College"),
      //       subtitle: Text("Go to college at 8:00 am"),
      //       trailing: Icon(Icons.favorite, color: Colors.red),
      //     ),
      //     ListTile(
      //       title: Text("Go to Office"),
      //       subtitle: Text("Go to college at 12:am"),
      //       textColor: Colors.pink,
      //     ),
      //   ],
      // ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(posts[index].userImageUrl),
                  ),
                  title: Text(posts[index].username),
                  subtitle: Text(posts[index].timeStamp),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.all(8),
                  child: Text(posts[index].contentText),
                ),
                Image.network(posts[index].contentImageUrl),
              ],
            ),
          );
        },
        itemCount: posts.length,
      ),
    );
  }
}

class Post {
  final String username;
  final String userImageUrl;
  final String timeStamp;
  final String contentText;
  final String contentImageUrl;
  Post({
    required this.username,
    required this.userImageUrl,
    required this.timeStamp,
    required this.contentText,
    required this.contentImageUrl,
  });
}

List<Post> posts = [
  Post(
    username: "John Doe",
    userImageUrl: 'https://picsum.photos/250?image=237',
    timeStamp: '2h',
    contentText: 'Enjoying the beautiful sunset at hthe beach!',
    contentImageUrl: 'https://picsum.photos/250?image=51',
  ),
  Post(
    username: "Mark Doe",
    userImageUrl: 'https://picsum.photos/250?image=238',
    timeStamp: '1d',
    contentText: 'Just got back from a fun vacation in the mountains.',
    contentImageUrl: 'https://picsum.photos/250?image=52',
  ),
];

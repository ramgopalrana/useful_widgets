import 'package:flutter/material.dart';

class BeautifulDrawerHeader extends StatelessWidget {
  const BeautifulDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // drawer: Drawer(
      //   child: ListView(
      //     padding: EdgeInsets.zero,
      //     children: <Widget>[
      //       // DrawerHeader(
      //       //   decoration: BoxDecoration(color: Colors.blue),
      //       //   child: Text('Menu'),
      //       // ),
      //       UserAccountsDrawerHeader(
      //         accountName: Text('Username'),
      //         accountEmail: Text('user@example.com'),
      //         currentAccountPicture: CircleAvatar(
      //           backgroundColor: Colors.orange,
      //           child: Text('U'),
      //         ),
      //       ),
      //       ListTile(
      //         leading: Icon(Icons.person),
      //         title: Text("Profile"),
      //         onTap: () {},
      //       ),
      //       ListTile(
      //         leading: Icon(Icons.home),
      //         title: Text('Home'),
      //         onTap: () {},
      //       ),
      //       ListTile(
      //         leading: Icon(Icons.feed),
      //         title: Text('Feed'),
      //         onTap: () {},
      //       ),
      //       ListTile(
      //         leading: Icon(Icons.settings),
      //         title: Text("Settings"),
      //         onTap: () {},
      //       ),
      //     ],
      //   ),
      // ),
      drawer: Drawer(
        child: ListView(
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://flutter-tutorial.net/images/sample_background_image.jpg',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(
                      'https://avatars.githubusercontent.com/u/33576285?v=4',
                    ),
                  ),
                  SizedBox(height: 10),
                  Text('John Doe', style: TextStyle(color: Colors.white)),
                  SizedBox(height: 10),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text('Info'),
              onTap: () {},
            ),
          ],
        ),
      ),

      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Drawer",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
      ),
    );
  }
}

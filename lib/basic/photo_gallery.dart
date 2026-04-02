import 'package:flutter/material.dart';

class Photogallery extends StatelessWidget {
  const Photogallery({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Gallery",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
      ),
      body: GridView.count(
        crossAxisCount: 3,
        children: [
          Image.network('https://picsum.photos/200?image=25'),
          Image.network('https://picsum.photos/200?image=26'),
          Image.network('https://picsum.photos/200?image=27'),
          Image.network('https://picsum.photos/200?image=28'),
          Image.network('https://picsum.photos/200?image=29'),
          Image.network('https://picsum.photos/200?image=30'),
          Image.network('https://picsum.photos/200?image=25'),
          Image.network('https://picsum.photos/200?image=26'),
          Image.network('https://picsum.photos/200?image=27'),
          Image.network('https://picsum.photos/200?image=28'),
          Image.network('https://picsum.photos/200?image=29'),
          Image.network('https://picsum.photos/200?image=30'),
          Image.network('https://picsum.photos/200?image=25'),
          Image.network('https://picsum.photos/200?image=26'),
          Image.network('https://picsum.photos/200?image=27'),
          Image.network('https://picsum.photos/200?image=28'),
          Image.network('https://picsum.photos/200?image=29'),
          Image.network('https://picsum.photos/200?image=30'),
        ],
      ),
    );
  }
}

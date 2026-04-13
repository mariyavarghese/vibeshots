import 'package:flutter/material.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            floating: true,
            title: Text(
              'InstaCloud',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                fontFamily: 'Outfit',
              ),
            ),
            actions: [
              IconButton(onPressed: null, icon: Icon(Icons.favorite_border)),
              IconButton(onPressed: null, icon: Icon(Icons.send_outlined)),
            ],
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Container(
                margin: const EdgeInsets.all(12),
                height: 400,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    'Post ${index + 1}',
                    style: TextStyle(color: Colors.grey.shade400),
                  ),
                ),
              ),
              childCount: 10,
            ),
          ),
        ],
      ),
    );
  }
}

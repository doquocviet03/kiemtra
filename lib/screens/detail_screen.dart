import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/post_model.dart';
import '../viewmodels/post_viewmodel.dart';

class DetailScreen extends StatelessWidget {
  final Post post;

  const DetailScreen({required this.post});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<PostViewModel>(context);
    bool isFav = vm.favorites.any((p) => p.id == post.id);

    return Scaffold(
      appBar: AppBar(title: const Text("Chi tiết")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network("https://picsum.photos/500/250"),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(post.title,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(post.body),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => vm.toggleFavorite(post),
                    child: Text(
                        isFav ? "Bỏ yêu thích" : "Yêu thích"),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
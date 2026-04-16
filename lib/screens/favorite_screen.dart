import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/post_viewmodel.dart';
import '../widgets/post_item.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<PostViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Yêu thích")),
      body: ListView.builder(
        itemCount: vm.favorites.length,
        itemBuilder: (_, i) =>
            PostItem(post: vm.favorites[i]),
      ),
    );
  }
}
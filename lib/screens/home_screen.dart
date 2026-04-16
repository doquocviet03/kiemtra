import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/post_viewmodel.dart';
import '../widgets/post_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String keySearch = "";

  @override
  void initState() {
    super.initState();
    Future.microtask(
            () => Provider.of<PostViewModel>(context, listen: false)
            .fetchPosts());
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<PostViewModel>(context);
    final list =
    keySearch.isEmpty ? vm.posts : vm.search(keySearch);

    return Scaffold(
      appBar: AppBar(title: const Text("News App")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Tìm kiếm...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => keySearch = v),
            ),
          ),
          Expanded(
            child: vm.isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
              itemCount: list.length,
              itemBuilder: (_, i) =>
                  PostItem(post: list[i]),
            ),
          )
        ],
      ),
    );
  }
}
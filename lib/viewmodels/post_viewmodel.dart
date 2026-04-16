import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class PostViewModel extends ChangeNotifier {
  final ApiService api = ApiService();

  List<Post> posts = [];
  List<Post> favorites = [];

  bool isLoading = false;
  String error = "";

  Future<void> fetchPosts() async {
    try {
      isLoading = true;
      error = "";
      notifyListeners();

      posts = await api.fetchPosts();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      error = "Lỗi kết nối API";
      notifyListeners();
    }
  }

  void toggleFavorite(Post post) {
    if (favorites.any((p) => p.id == post.id)) {
      favorites.removeWhere((p) => p.id == post.id);
    } else {
      favorites.add(post);
    }
    notifyListeners();
  }

  List<Post> search(String key) {
    return posts
        .where((p) =>
        p.title.toLowerCase().contains(key.toLowerCase()))
        .toList();
  }
}
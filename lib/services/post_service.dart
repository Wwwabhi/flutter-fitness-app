import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fitness/models/post_model.dart';

class PostService {
  Future<List<PostModel>> fetchPost() async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/posts')
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
final List<dynamic> posts = data['posts'];
return posts.map((e) => PostModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load posts');
    }
  }
}

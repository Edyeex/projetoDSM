import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class ApiService {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com'; // a desgraça da url do DragonBall quase destruiu meu código, então essa foi a unica que funcionou

  Future<List<Post>> fetchPosts() async {
    final response = await http.get(Uri.parse('$baseUrl/posts'));

    if (response.statusCode == 200) {
      List<dynamic> body = json.decode(response.body);
      return body.map((dynamic item) => Post.fromJson(item)).toList();
    } else {
      throw Exception('Falha ao carregar os posts');
    }
  }
}

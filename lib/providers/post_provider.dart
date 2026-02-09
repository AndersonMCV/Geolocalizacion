import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../models/post_model.dart';
import '../network/dio_client.dart';
import '../state/app_state.dart';

class PostProvider extends ChangeNotifier {
  final Dio _dio = DioClient.createDio();

  AppState state = AppState.loading;
  List<Post> posts = [];
  String errorMessage = '';

  Future<void> fetchPosts() async {
    state = AppState.loading;
    notifyListeners();

    try {
      final response = await _dio.get('/posts');

      final data = response.data as List;

      if (data.isEmpty) {
        state = AppState.empty;
      } else {
        posts = data.map((e) => Post.fromJson(e)).toList();
        state = AppState.success;
      }
    } catch (e) {
      errorMessage = 'Error de red. Intenta nuevamente.';
      
      // Extract more specific error info if available, as in our BLoC implementation
      if (e is DioException) {
          if (e.response != null) {
              errorMessage = 'Error ${e.response?.statusCode}: ${e.response?.statusMessage ?? "Error de Red"}';
          } else if (e.error != null) {
              errorMessage = e.error.toString();
          }
      }
      
      state = AppState.error;
    }

    notifyListeners();
  }
}

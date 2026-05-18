import 'package:dio/dio.dart';

class CatApiService {
  final Dio dio = Dio();

  Future<String> getRandomCatImage() async {
    final response = await dio.get('https://cdn2.thecatapi.com/images/2vu.jpg');
    
    final String catUrl = response.data['url']; 
    return catUrl;
  }
}
import 'dart:math';
import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../domain/models/character.dart';
import '../../domain/models/episode.dart';
import '../../domain/repositories/content_repository.dart';

class ContentRepositoryImpl implements ContentRepository {
  static const String _baseUrl = 'https://rickandmortyapi.com/api';
  final Dio _dio = DioClient.instance;

  @override
  Future<Episode> getRandomEpisode() async {
    try {
      final random = Random();
      final episodeId = random.nextInt(51) + 1;
      final url = '$_baseUrl/episode/$episodeId';

      final response = await _dio.get(url);

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return Episode.fromJson(data);
      }
      throw _createDioException(response, 'Failed to load episode');
    } on DioException catch (e) {
      throw Exception('Error fetching episode: ${e.message}');
    }
  }

  @override
  Future<List<Character>> getCharacters({int page = 1}) async {
    try {
      final url = '$_baseUrl/character';
      final queryParameters = {'page': page};

      final response = await _dio.get(url, queryParameters: queryParameters);

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        final results = data['results'] as List<dynamic>;
        return results
            .map((json) => Character.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      throw _createDioException(response, 'Failed to load characters');
    } on DioException catch (e) {
      throw Exception('Error fetching characters: ${e.message}');
    }
  }

  @override
  Future<Character> getRandomCharacter() async {
    try {
      final random = Random();
      final characterId = random.nextInt(826) + 1;
      final url = '$_baseUrl/character/$characterId';

      final response = await _dio.get(url);

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return Character.fromJson(data);
      }
      throw _createDioException(response, 'Failed to load character');
    } on DioException catch (e) {
      throw Exception('Error fetching random character: ${e.message}');
    }
  }

  DioException _createDioException(Response response, String message) {
    return DioException(
      requestOptions: response.requestOptions,
      response: response,
      message: '$message: ${response.statusCode}',
    );
  }
}

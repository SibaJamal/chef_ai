import 'package:chef_ai/core/errors/failure.dart';
import 'package:chef_ai/core/network/api_client.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/remote/gemini_api_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiApiServiceImpl implements GeminiApiService {
  GeminiApiServiceImpl({required ApiClient apiClient}) : _dio = apiClient.dio;

  String get _apiKey => dotenv.env['GEMINI_API_KEY']?.trim() ?? '';

  String get _baseUrl => dotenv.env['GEMINI_BASE_URL']?.trim() ?? '';

  final Dio _dio;

  @override
  Future<String> generateJson({required String prompt}) async {
    if (_apiKey.isEmpty || _baseUrl.isEmpty) {
      throw const ConfigurationFailure();
    }

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        _baseUrl,
        queryParameters: {'key': _apiKey},
        data: {
          'contents': [
            {
              "role": "user",
              'parts': [
                {'text': prompt},
              ],
            },
          ],
          'generationConfig': {
            'responseMimeType': 'application/json',
            'temperature': 0.4,
          },
        },
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      final text = _extractResponseText(response.data);
      if (text == null || text.isEmpty) {
        throw const AiFailure('Empty response from Gemini API');
      }

      return text;
    } on Failure {
      rethrow;
    } on DioException catch (error) {
      final message = error.response?.data?.toString() ?? error.message;
      if (error.response?.statusCode == 429) {
        throw ServerFailure("Rate limit exceeded. Try again later.");
      }
      if (error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure(message ?? 'Network connection failed');
      }
      throw ServerFailure(message ?? 'Gemini API request failed');
    }
  }

  String? _extractResponseText(Map<String, dynamic>? data) {
    final candidates = data?['candidates'] as List<dynamic>?;
    if (candidates == null || candidates.isEmpty) return null;

    final content = candidates.first['content'] as Map<String, dynamic>?;
    final parts = content?['parts'] as List<dynamic>?;
    if (parts == null || parts.isEmpty) return null;

    return parts.first['text'] as String?;
  }
}

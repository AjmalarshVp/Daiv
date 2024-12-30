import '../../../core/network/network_service.dart';
import '../../../utils/constants/api_end_points.dart';
import '../data/models/astro_prediction_model.dart';
import 'i_astro_prediction_repository.dart';
class AstroPredictionRepositoryImpl implements IAstroPredictionRepository {
  final NetworkService _networkService;



  AstroPredictionRepositoryImpl(this._networkService);

  @override
  Future<AstroPrediction> fetchAstroPrediction(String zodiac, String date) async {
    try {
      print('Fetching astro prediction for $zodiac on $date');

      final response = await _networkService.get(
        endpoint: ApiEndPoints.getAstroPredictions,
        queryParameters: {'zodiac': zodiac, 'date': date},
      );

      print('Response: ${response.body}');

      if (response.body is Map<String, dynamic>) {
        return AstroPrediction.fromJson(response.body);
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      print('Error fetching astro prediction: $e');
      rethrow;
    }
  }
}

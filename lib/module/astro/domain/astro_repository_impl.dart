import '../../../core/network/network_service.dart';
import '../../../utils/constants/api_end_points.dart';
import '../data/models/astro_event_calender_model.dart';
import '../data/models/astro_panchang_model.dart';
import '../data/models/astro_prediction_model.dart';
import 'i_astro_repository.dart';

class AstroRepositoryImpl implements IAstroRepository {
  final NetworkService _networkService;

  AstroRepositoryImpl(this._networkService);

  @override
  Future<AstroPanchang> fetchAstroPanchang(String date) async {
    try {
      print("Fetching Astro Panchang for date: $date");
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getAstroPanchang,
        queryParameters: {'date': date},
      );
      print("Response received: ${response.body}");
      if (response.body is Map<String, dynamic>) {
        return AstroPanchang.fromJson(response.body);
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      print("Error fetching Astro Panchang: $e");
      rethrow;
    }
  }

  @override
  Future<AstroPrediction> fetchAstroPrediction(
      String zodiac, String date) async {
    try {
      print("Fetching Astro Prediction for zodiac: $zodiac and date: $date");
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getAstroPredictions,
        queryParameters: {'zodiac': zodiac, 'date': date},
      );
      print("Response received: ${response.body}");
      if (response.body is Map<String, dynamic>) {
        return AstroPrediction.fromJson(response.body);
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      print("Error fetching Astro Prediction: $e");
      rethrow;
    }
  }

  @override
  Future<AstroCalendar> fetchAstroCalendar(String date) async {
    try {
      print("Fetching Astro Calendar for date: $date");
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getCalendarEvents,
        queryParameters: {
          'date': date,
          'page': 0,
          'size': 100,
        },
      );
      print("Response received: ${response.body}");
      if (response.body is Map<String, dynamic>) {
        return AstroCalendar.fromJson(response.body);
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      print("Error fetching Astro Calendar: $e");
      rethrow;
    }
  }


  @override
  Future<AstroCalendar> fetchAstroCalendarDates (String date) async {
    try {
      print("Fetching Astro Calendar for date: $date");
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getCalendarEventsdates,
        // queryParameters: {
        //   'date': date,
        //   'page': 0,
        //   'size': 100,
        // },
      );
      print("Response received: ${response.body}");
      if (response.body is Map<String, dynamic>) {
        return AstroCalendar.fromJson(response.body);
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      print("Error fetching Astro Calendar: $e");
      rethrow;
    }
  }



  // http://13.127.82.162:9095/calendar/get/by-month?date=2025-01-25&page=0&size=10



}

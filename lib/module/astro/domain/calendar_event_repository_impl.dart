import '../../../core/network/network_service.dart';
import '../../../utils/constants/api_end_points.dart';
import '../data/models/astro_event_calender_model.dart';
import 'i_calendar_event_repository.dart';


class AstroCalendarRepositoryImpl implements IAstroCalendarRepository {
  final NetworkService _networkService;

  AstroCalendarRepositoryImpl(this._networkService);

  @override
  Future<AstroCalendar> fetchAstroCalendar(String date) async {
    try {
      print('Fetching Astro Calendar...');
      print('API Endpoint: ${ApiEndPoints.getCalendarEvents}');
      print('Query Parameters: { "date": "$date" }');

      final response = await _networkService.get(
        endpoint: ApiEndPoints.getCalendarEvents,
        queryParameters: {'date': date},
      );

      print('API Response:');
      print('Status Code: ${response.code}');
      print('Response Body: ${response.body}');

      if (response.body is Map<String, dynamic>) {
        return AstroCalendar.fromJson(response.body);
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      print('Error fetching Astro Calendar: $e');
      rethrow;
    }
  }
}

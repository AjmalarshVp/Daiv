// import '../../../core/network/network_service.dart';
// import '../../../utils/constants/api_end_points.dart';
// import '../data/models/astro_panchang_model.dart';
// import 'i_astro_panchang_repository.dart';
//
// class AstroPanchangRepositoryImpl implements IAstroPanchangRepository {
//   final NetworkService _networkService;
//
//   AstroPanchangRepositoryImpl(this._networkService);
//
//   @override
//   Future<AstroPanchang> fetchAstroPanchang(String date) async {
//     try {
//       final response = await _networkService.get(
//         endpoint: ApiEndPoints.getAstroPanchang,
//         queryParameters: {'date': date},
//       );
//
//       if (response.body is Map<String, dynamic>) {
//         return AstroPanchang.fromJson(response.body);
//       } else {
//         throw Exception('Unexpected response format: ${response.body}');
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }
// }


import '../../../core/network/network_service.dart';
import '../../../utils/constants/api_end_points.dart';
import '../data/models/astro_panchang_model.dart';
import 'i_astro_panchang_repository.dart';

class AstroPanchangRepositoryImpl implements IAstroPanchangRepository {
  final NetworkService _networkService;

  AstroPanchangRepositoryImpl(this._networkService);

  @override
  Future<AstroPanchang> fetchAstroPanchang(String date) async {
    try {
      // Log the API request details
      print('Fetching Astro Panchang...');
      print('API Endpoint: ${ApiEndPoints.getAstroPanchang}');
      print('Query Parameters: { "date": "$date" }');

      final response = await _networkService.get(
        endpoint: ApiEndPoints.getAstroPanchang,

        queryParameters: {'date': date},
      );

      // Log the API response details
      print('API Response:');
      print('Status Code: ${response.code}');
      print('Response Body: ${response.body}');

      if (response.body is Map<String, dynamic>) {
        return AstroPanchang.fromJson(response.body);
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      // Log the error if any exception occurs
      print('Error fetching Astro Panchang: $e');
      rethrow;
    }
  }
}

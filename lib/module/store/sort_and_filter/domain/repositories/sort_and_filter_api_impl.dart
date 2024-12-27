import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/sort_and_filter/domain/repositories/sort_and_filter_api.dart';

class SortAndFilterApiImpl extends SortAndFilterApi {
  final NetworkService networkService = NetworkService();
}

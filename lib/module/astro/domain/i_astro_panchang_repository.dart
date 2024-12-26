import '../data/models/astro_panchang_model.dart';

abstract class IAstroPanchangRepository {
  Future<AstroPanchang> fetchAstroPanchang(String date);
}

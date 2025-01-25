import '../data/models/astro_panchang_model.dart';
import '../data/models/astro_prediction_model.dart';
import '../data/models/astro_event_calender_model.dart';

abstract class IAstroRepository {
  Future<AstroPanchang> fetchAstroPanchang(String date);
  Future<AstroPrediction> fetchAstroPrediction(String zodiac, String date);
  Future<AstroCalendar> fetchAstroCalendar(String date);
  Future<AstroCalendar> fetchAstroCalendarDates(String date);
}

import '../data/models/astro_event_calender_model.dart';

abstract class IAstroCalendarRepository {
  Future<AstroCalendar> fetchAstroCalendar(String date);
}

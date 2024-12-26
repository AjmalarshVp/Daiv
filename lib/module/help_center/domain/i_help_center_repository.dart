
import 'package:daiv/module/help_center/data/model/faq_model.dart';

abstract interface class IHelpCenterRepository {

  Future <FaqModel> getFaqs ();
}


import 'package:daiv/module/pujari/data/model/filtered_pujari_model.dart';

class SelectPujariArgs {
  final String pujariName;
  final String place;
  final String experiance;
  final String ratings;
  final String imagepath;
  final List<Lineage> lineage;
  final PujariContent pujariContent;


  SelectPujariArgs( {
    required this.pujariName,
    required this.lineage,
    required this.place,
    required this.ratings,
    required this.experiance,
    required this.imagepath,
    required this.pujariContent

  });
}
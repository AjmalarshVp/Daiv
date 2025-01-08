class OptionsModel {
  List<String> states;
  List<String> castes;
  List<String> availabilityModes;

  OptionsModel({
    required this.states,
    required this.castes,
    required this.availabilityModes,
  });

  factory OptionsModel.fromJson(Map<String, dynamic> json) => OptionsModel(
        states: List<String>.from(json["states"].map((x) => x)),
        castes: List<String>.from(json["castes"].map((x) => x)),
        availabilityModes:
            List<String>.from(json["availabilityModes"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "states": List<dynamic>.from(states.map((x) => x)),
        "castes": List<dynamic>.from(castes.map((x) => x)),
        "availabilityModes":
            List<dynamic>.from(availabilityModes.map((x) => x)),
      };
}

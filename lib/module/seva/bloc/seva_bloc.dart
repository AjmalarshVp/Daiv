

import 'package:bloc/bloc.dart';
import 'package:daiv/module/seva/data/donation_model.dart';
import 'package:meta/meta.dart';

part 'seva_event.dart';

part 'seva_state.dart';

class SevaBloc extends Bloc<SevaEvent, SevaState> {
  static final SevaBloc _instance = SevaBloc._internal();

  SevaBloc._internal() : super(SevaInitial()) {
    on<ChangeButtonValue>(_onChangeButton);
    on<ProceedButton>(_onProceedButton);
  }

  List<Map<String, int>> donationList = [];

  factory SevaBloc() {
    return _instance;
  }

  _onChangeButton(ChangeButtonValue event, emit) {
    emit(ChangeButtonState(isChange: event.isChange));
  }

  _onProceedButton(ProceedButton event, emit) {
    print(event.donationModel.donationValue);
    Map<String, int> donationValue = event.donationModel.donationValue;

    bool keyExists = false;
    for (var donation in donationList) {
      if (donation.containsKey(donationValue.keys.first)) {
        donation[donationValue.keys.first] =
            donationValue[donationValue.keys.first]!;
        keyExists = true;
        break;
      }
    }

    if (!keyExists) {
      donationList.add(Map<String, int>.from(donationValue));
    }
    int totalAmount = 0;
    for (var donation in donationList) {
      totalAmount += donation.values.fold(0, (sum, value) => sum + value);
    }

    print(donationList);
    emit(ProceedButtonState(
        isChange: event.isChange,
        amount: totalAmount.toString(),
        donationList: donationList));
  }
}

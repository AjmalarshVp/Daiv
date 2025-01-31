import 'package:bloc/bloc.dart';
import 'package:daiv/module/spinning_screen/data/model/bhagyachakra_model.dart';
import 'package:daiv/module/spinning_screen/domain/BhagyaChakraRepo.dart';
import 'package:meta/meta.dart';

part 'spinner_event.dart';
part 'spinner_state.dart';

class SpinnerBloc extends Bloc<SpinnerEvent, SpinnerState> {
  late BhagyaChakraRepo repo;
  List<BhagyaChakraResponse> data = [];

  SpinnerBloc(this.repo) : super(SpinnerInitial()) {
    on<SpinnerStartEvent>(spinner);
    on<GetBhagyaEvent>(_getBhagyaEvent);
    on<PostBhagyaPoints>(_postBhagyaPoints);
  }

  spinner(SpinnerStartEvent event, emit) {
    print(".........Ajmal....bloc.........${event.value}");
    emit(SpinnerValueState(value: event.value));
    print(".........Ajmal....bloc....Done.....${event.value}");
  }

  _getBhagyaEvent(GetBhagyaEvent event, emit) async {
    data.clear();
    BhagyaChakraModel res = await repo.getYourBhagya();
    data.addAll(res.bhagyaChakraResponses);
    emit(ShowBhagyaState(
        data: data, played: res.played, timeLeft: res.timeLeft));
  }

  _postBhagyaPoints(PostBhagyaPoints event, emit) async {
    bool result = await repo.postYourBhagya(data[event.id].id);
  }
}

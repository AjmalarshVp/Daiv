import 'package:daiv/module/tarot/data/tarot_model.dart';
import 'package:daiv/module/tarot/domain/i_tarot_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'tarot_event.dart';
part 'tarot_state.dart';

class TarotBloc extends Bloc<TarotEvent, TarotState> {
  final ITarotRepository _repository;

  TarotBloc(this._repository) : super(TarotInitialState()) {
    on<GetTarotEvent>(_getTarotEvent);
    on<CloseButtonClick>(closeButtonClick);
    on<PostCardEvent>(postCardEvent);
  }

  void _getTarotEvent(GetTarotEvent event, Emitter<TarotState> emit) async {
    try {
      final res = await _repository.getTarotData(
        date: event.date,
        isText: event.isText,
      );
      return emit(TarotFetchState(res));
    } catch (e) {
      return emit(TarotErrorState(e.toString()));
    }
  }

  void closeButtonClick(CloseButtonClick event, Emitter<TarotState> emit) {
    emit(CloseButtonClickState());
  }

  void postCardEvent(PostCardEvent event, Emitter<TarotState> emit) {
    _repository.postTarotCard(event.cardIndex, event.date, event.isText);
  }
}

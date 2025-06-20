import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/store/review/data/model/review_model.dart';
import 'package:daiv/module/store/review/domain/repositories/review_api.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'review_event.dart';

part 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final ReviewApi reviewApi;

  ReviewBloc({required this.reviewApi}) : super(InitialState()) {
    on<GetReviews>(_getReviews);
  }

  void _getReviews(GetReviews event, Emitter<ReviewState> emit) async {
    try {
      ReviewModel response =
          await reviewApi.getReviews(event.productId, event.productType);
      emit(Reviews(data: response));
    } on NetworkResponseModel catch (e) {
      emit(ReviewError(errorMessage: e.message));
    }
  }
}

import 'package:daiv/common_import.dart';
import 'package:daiv/module/astro/data/models/astro_prediction_model.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_bloc.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PredictionText extends StatelessWidget {
  final String Function(AstroPrediction prediction) textExtractor;
  final Color Function(AstroPrediction prediction)? colorExtractor;
  final TextStyle? style;
  final String defaultMessage;
  final Widget? loadingWidget;

  const PredictionText({
    super.key,
    required this.textExtractor,
    this.colorExtractor,
    this.style,
    this.defaultMessage = 'Select a Rashi to view predictions.',
    this.loadingWidget,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AstroBloc, AstroState>(
      buildWhen: (pre, cur) {
        return (cur is AstroPredictionLoadedState);
      },
      listener: (context, state) {
        if (state is AstroErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        if (state is AstroPredictionLoadedState) {
          final prediction = state.prediction;
          return Text(
            textExtractor(prediction),
            style: style?.copyWith(
              color:
              colorExtractor != null ? colorExtractor!(prediction) : null,
            ),
          );
        } else if (state is AstroLoadingState) {
          return loadingWidget ??
              const Center(
                child: Text("data"),
              );
          // return loadingWidget ?? CircularProgressIndicator();
        } else if (state is AstroErrorState) {
          return Text(
            'Error: ${state.message}',
            style: style?.copyWith(color: Colors.red),
          );
        } else {
          return Text(
            defaultMessage,
            style: style,
          );
        }
      },
    );
  }
}

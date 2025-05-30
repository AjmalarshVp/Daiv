import 'package:daiv/common_import.dart';
import 'package:daiv/module/astro/data/models/astro_prediction_model.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_bloc.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_state.dart';
import 'package:daiv/module/favourites/presentation/screens/book_seemore_screen.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PredictionText extends StatelessWidget {
  final String Function(AstroPrediction prediction) textExtractor;
  final Color Function(AstroPrediction prediction)? colorExtractor;
  final TextStyle? style;
  final String defaultMessage;
  final Widget? loadingWidget;
  final bool isLuckyWidget;

  const PredictionText(
      {super.key,
      required this.textExtractor,
      this.colorExtractor,
      this.style,
      this.defaultMessage = '',
      this.loadingWidget,
      this.isLuckyWidget = false});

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
          return isLuckyWidget
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: colorExtractor != null
                          ? colorExtractor!(prediction)
                          : null,
                    ),
                    5.wGap,
                    Expanded(
                      child: Text(
                        textExtractor(prediction),
                        overflow: TextOverflow.ellipsis,
                        style: style?.copyWith(color: Colors.black
                            //     colorExtractor != null
                            //         ? colorExtractor!(prediction)
                            //         : null,
                            ),
                      ),
                    )
                  ],
                )
              : Expanded(
                  child: Text(
                    textExtractor(prediction),
                    style: style?.copyWith(color: Colors.black
                        // colorExtractor != null
                        //     ? colorExtractor!(prediction)
                        //     : null,
                        ),
                  ),
                );
        } else if (state is AstroLoadingState) {
          return loadingWidget ??
              const Center(
                child: Text(""),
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

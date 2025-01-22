import 'package:daiv/common_import.dart';
import 'package:daiv/module/astro/data/models/astro_panchang_model.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_bloc.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PanchangText extends StatelessWidget {
  final String Function(AstroPanchang panchang) textExtractor;
  final TextStyle? style;
  final String defaultMessage;

  const PanchangText({
    super.key,
    required this.textExtractor,
    this.style,
    this.defaultMessage = 'No Panchang data available.',
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AstroBloc, AstroState>(
      builder: (context, state) {
        if (state is AstroPanchangLoadedState) {
          final panchang = state.panchang;
          return Text(
            textExtractor(panchang),
            style: style,
          );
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

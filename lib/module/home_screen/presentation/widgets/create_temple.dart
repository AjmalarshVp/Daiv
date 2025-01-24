import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/temple/domain/temple_repo_impl.dart';
import 'package:daiv/module/temple/presentation/bloc/temple_bloc.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/string_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CreateTempleWidget extends StatefulWidget {
  const CreateTempleWidget({super.key});

  @override
  State<CreateTempleWidget> createState() => _CreateTempleWidgetState();
}

class _CreateTempleWidgetState extends State<CreateTempleWidget> {
  late TempleBloc _bloc;

  @override
  void initState() {
    _bloc = TempleBloc(TempleRepoImpl())..add(GetTempleGodEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    return Column(
      children: [
        Image.asset(
          AssetsPath.temple,
          height: 200,
          width: 200,
          fit: BoxFit.fill,
        ),
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Container(
            height: 150,
            width: size.width - 20,
            decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 6,
                    blurRadius: 10,
                    offset: const Offset(0, 3), // changes position of shadow
                  ),
                ],
                color: Colors.white,
                borderRadius: const BorderRadius.all(Radius.circular(10))),
            child: BlocProvider(
              create: (context) => _bloc,
              child: BlocBuilder<TempleBloc, TempleState>(
                builder: (context, state) {
                  if (state is TempleGodState) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            "Never miss your pooja again!",
                            style: theme
                                .extension<TextStyleThemeExtension>()
                                ?.bold18!
                                .copyWith(color: const Color(0xff904D1E)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            state.gods.isNotEmpty
                                ? "View your temple with your daiva established."
                                : 'Create your  temple with your daiva established.',
                            style: theme
                                .extension<TextStyleThemeExtension>()
                                ?.regular13!
                                .copyWith(color: Colors.black),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(12)),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.transparent.withOpacity(0.3),
                                    spreadRadius: 4,
                                    blurRadius: 10,
                                    offset: const Offset(0, 3),
                                  )
                                ]),
                            child: SizedBox(
                              height: 40,
                              child: UnicornOutlineButton(
                                strokeWidth: 2,
                                radius: 10,
                                gradient: const LinearGradient(colors: [
                                  //
                                  Color(0xffF2CF66),
                                  Color(0xffFFEAAE),
                                  Color(0xffCD9738)
                                ]),
                                child: Text(
                                    state.gods.isNotEmpty
                                        ? 'View Temple'
                                        : 'Create Temple',
                                    style: const TextStyle(fontSize: 16)),
                                onPressed: () async {
                                  if (state.gods.isEmpty) {
                                    final SecureStorage storage =
                                        SecureStorage();
                                    bool val = await storage
                                        .read(
                                            key: SecureStorageEnum
                                                .templeShowCase.name)
                                        .toBool();
                                    if (!val) {
                                      storage.write(
                                          key: SecureStorageEnum
                                              .templeShowCase.name,
                                          value: 'true');
                                    }
                                    if (mounted) {
                                      context
                                          .push(
                                              Routes.showCaseCreateTempleScreen,
                                              extra: !val)
                                          .then((index) =>
                                              _bloc.add(GetTempleGodEvent()));
                                    }
                                  } else {
                                    context.push(Routes.templeScreen);
                                  }
                                },
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                        ],
                      ),
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 30,
        )
      ],
    );
  }
}

class UnicornOutlineButton extends StatelessWidget {
  final _GradientPainter _painter;
  final Widget _child;
  final VoidCallback? _callback;
  final double _radius;

  UnicornOutlineButton({
    super.key,
    required double strokeWidth,
    required double radius,
    required Gradient gradient,
    required Widget child,
    required VoidCallback? onPressed,
  })  : _painter = _GradientPainter(
            strokeWidth: strokeWidth, radius: radius, gradient: gradient),
        _child = child,
        _callback = onPressed,
        _radius = radius;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _painter,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _callback,
        child: InkWell(
          borderRadius: BorderRadius.circular(_radius),
          onTap: _callback,
          child: Container(
            decoration: const BoxDecoration(
              // color: Colors.white,
              boxShadow: [
                //  BoxShadow(
                //   color: Colors.black.withOpacity(0.3),
                //   spreadRadius: 4,
                //   blurRadius: 10,
                //   offset: Offset(0, 3),
                // ),
              ],
            ),
            constraints: const BoxConstraints(minWidth: 128, minHeight: 48),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                _child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GradientPainter extends CustomPainter {
  final Paint _paint = Paint();
  final double radius;
  final double strokeWidth;
  final Gradient gradient;

  _GradientPainter(
      {required double strokeWidth,
      required double radius,
      required Gradient gradient})
      : strokeWidth = strokeWidth,
        radius = radius,
        gradient = gradient;

  @override
  void paint(Canvas canvas, Size size) {
    // create outer rectangle equals size
    Rect outerRect = Offset.zero & size;
    var outerRRect =
        RRect.fromRectAndRadius(outerRect, Radius.circular(radius));

    // create inner rectangle smaller by strokeWidth
    Rect innerRect = Rect.fromLTWH(strokeWidth, strokeWidth,
        size.width - strokeWidth * 2, size.height - strokeWidth * 2);
    var innerRRect = RRect.fromRectAndRadius(
        innerRect, Radius.circular(radius - strokeWidth));

    // apply gradient shader
    _paint.shader = gradient.createShader(outerRect);

    // create difference between outer and inner paths and draw it
    Path path1 = Path()..addRRect(outerRRect);
    Path path2 = Path()..addRRect(innerRRect);
    var path = Path.combine(PathOperation.difference, path1, path2);
    canvas.drawPath(path, _paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => oldDelegate != this;
}

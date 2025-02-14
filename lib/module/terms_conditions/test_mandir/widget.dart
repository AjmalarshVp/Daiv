import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:simple_3d/simple_3d.dart';
import 'dart:async';
import 'package:simple_3d_renderer/simple_3d_renderer.dart';
import 'package:util_simple_3d/util_simple_3d.dart';

///
class ImageRainView extends StatefulWidget {


  final Widget child;
  final Size viewSize;
  final List<Uint8List> images;
  final List<Uint8List> backImages;
  final bool isRandomPositionY;
  final int frontObjNum;
  final int backObjNum;
  final VRange frontObjSize;
  final VRange backObjSize;
  final EnumDropType dropType;
  final double minBrightness;
  final int fps;
  final Sp3dPhysics Function()? customPhysicsCreation;

  const ImageRainView(
      {required this.child,
      required this.viewSize,
      required this.images,
      required this.backImages,
      this.isRandomPositionY = true,
      this.frontObjNum = 20,
      this.backObjNum = 20,
      this.frontObjSize = const VRange(min: 8, max: 32),
      this.backObjSize = const VRange(min: 8, max: 32),
      this.dropType = EnumDropType.hirahiraDrop,
      this.fps = 60,
      this.minBrightness = 0.0,
      this.customPhysicsCreation,
      super.key});

  @override
  State<ImageRainView> createState() => _ImageRainViewState();

  Sp3dPhysics _getDropPhysics(int fps) {
    if (customPhysicsCreation != null) {
      return customPhysicsCreation!();
    }
    switch (dropType) {
      // case EnumDropType.rotatingDrop:
      //   return RotatingDropPhysics(fps: fps);
      case EnumDropType.spinDrop3D:
        return SpinDrop3DPhysics(fps: fps);
      case EnumDropType.hirahiraDrop:
        return HirahiraDropPhysics(viewSize, fps: fps);
      case EnumDropType.basicDrop:
        return BasicDropPhysics();
      case EnumDropType.rainDrop:
        return RainDropPhysics();
    }
  }

  Sp3dObj createObj(VRange targetSize) {
    final double objSize = targetSize.getRandomInRange();
    final int targetImageIndex = Random().nextInt(images.length);
    final Sp3dObj r = UtilImageTileCreator.imageTile(
        objSize, images[targetImageIndex], backImages[targetImageIndex]);
    r.physics = _getDropPhysics(fps);
    if (r.physics!.rotateAxis != null) {
      r.rotate(r.physics!.rotateAxis!, Random().nextDouble() * 360 * pi / 180);
    }
    if (isRandomPositionY) {
      r.move(Sp3dV3D(viewSize.width * Random().nextDouble(),
          (viewSize.height * 1.125) * Random().nextDouble(), 0));
    } else {
      r.move(Sp3dV3D(viewSize.width * Random().nextDouble(), 0, 0));
    }
    return r;
  }
}

class _ImageRainViewState extends State<ImageRainView> {
  final List<Sp3dObj> _frontObjs = [];
  final List<Sp3dObj> _backObjs = [];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < widget.frontObjNum; i++) {
      _frontObjs.add(widget.createObj(widget.frontObjSize));
    }
    for (int i = 0; i < widget.backObjNum; i++) {
      _backObjs.add(widget.createObj(widget.backObjSize));
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, boxConstraints) {
      return ElementsFlowView(
        viewSize: widget.viewSize,
        frontLayerElements: _frontObjs,
        backLayerElements: _backObjs,
        minBrightness: widget.minBrightness,
        fps: widget.fps,
        key: UniqueKey(),
        child: widget.child,
      );
    });
  }
}

enum EnumDropType {
  // rotatingDrop,
  spinDrop3D,
  hirahiraDrop,
  basicDrop,
  rainDrop
}

///
class BasicDropPhysics extends Sp3dPhysics {
  final int fps;

  /// * [fps] : The screen fps.
  BasicDropPhysics({this.fps = 60});

  /// object speed.
  @override
  double? get speed {
    return 60 / fps;
  }

  @override
  Sp3dV3D? get velocity {
    return Sp3dV3D(0, -1, 0) * speed!;
  }
}

class HirahiraDropPhysics extends Sp3dPhysics {
  double _nowPoint = 0;

  final double baseFallSpeed;
  late final double _fallSpeed;

  final int _lrMovement = Random().nextBool() ? 1 : -1;

  final double minShiftValue;
  final double maxShiftValue;
  late final double _shiftValue;

  final Size size;

  late final double _targetLength;

  late final double rotationSpeed;
  late final double rotationDirection;

  final int fps;
  HirahiraDropPhysics(this.size,
      {double? rotationSpeed,
      double? rotationDirection,
      this.baseFallSpeed = 0.7,
      this.fps = 60,
      this.minShiftValue = 1.5,
      this.maxShiftValue = 3.0}) {
    this.rotationSpeed = rotationSpeed ?? Random().nextDouble() / 10 + 0.01;
    this.rotationDirection =
        rotationDirection ?? (Random().nextBool() ? 1.0 : -1.0);
    rotateAxis = Random().nextDouble() < 0.8
        ? Sp3dV3D(1, 1, 0).nor()
        : Sp3dV3D(-1, 1, 0).nor();
    _fallSpeed = Random().nextDouble() + baseFallSpeed;
    _shiftValue =
        VRange(min: minShiftValue, max: maxShiftValue).getRandomInRange();
    _targetLength = size.width > size.height ? size.width : size.height;
  }

  @override
  double get speed {
    return 60 / fps;
  }

  double _convertSineWave(double v) {
    double value = (2 * pi * v * speed) / (_targetLength / _shiftValue);
    return sin(value);
  }

  /// object motion velocity.
  @override
  Sp3dV3D? get velocity {
    _nowPoint += 1;
    if (_nowPoint * speed > (_targetLength / _shiftValue)) {
      _nowPoint = 1;
    }
    final double x = (_convertSineWave(_nowPoint) * _lrMovement).toDouble();
    return Sp3dV3D(0, -1 * _fallSpeed * speed, 0) + Sp3dV3D(x * speed, 0, 0);
  }

  /// object rotation parameter.
  @override
  double? get angularVelocity => rotationDirection * rotationSpeed * speed;
}

class RainDropPhysics extends Sp3dPhysics {
  /// fpsによらず速度を一定にするためのパラメータ
  final int fps;

  /// * [fps] : The screen fps.
  RainDropPhysics({this.fps = 60});

  /// object speed.
  @override
  double? get speed {
    return 60 / fps;
  }

  /// object motion velocity.
  @override
  Sp3dV3D? get velocity {
    return Sp3dV3D(0, -12, 0) * speed!;
  }
}

// class RotatingDropPhysics extends Sp3dPhysics {
//   late final double rotationDirection;
//   late final double rotationSpeed;
//
//   final int fps;
//
//   RotatingDropPhysics(
//       {double? rotationSpeed, double? rotationDirection, this.fps = 60}) {
//     this.rotationSpeed = rotationSpeed ?? Random().nextDouble() / 10 + 0.01;
//     this.rotationDirection =
//         rotationDirection ?? (Random().nextBool() ? 1.0 : -1.0);
//   }
//
//   @override
//   double? get speed {
//     return 60 / fps;
//   }
//
//   @override
//   Sp3dV3D? get velocity {
//     return Sp3dV3D(0, -1, 0) * speed!;
//   }
//
//   @override
//   Sp3dV3D? get rotateAxis {
//     return Sp3dV3D(0, 0, -1);
//   }
//
//   @override
//   double? get angularVelocity => rotationDirection * rotationSpeed * speed!;
// }

class SpinDrop3DPhysics extends Sp3dPhysics {
  late final double rotationSpeed;
  late final double rotationDirection;

  final int fps;

  SpinDrop3DPhysics(
      {double? rotationSpeed, double? rotationDirection, this.fps = 60}) {
    this.rotationSpeed = rotationSpeed ?? Random().nextDouble() / 10 + 0.01;
    this.rotationDirection =
        rotationDirection ?? (Random().nextBool() ? 1.0 : -1.0);
    rotateAxis = Random().nextDouble() < 0.8
        ? Sp3dV3D(1, 1, 0).nor()
        : Sp3dV3D(-1, 1, 0).nor();
  }

  @override
  double get speed {
    return 60 / fps;
  }

  @override
  Sp3dV3D? get velocity {
    return Sp3dV3D(0, -1, 0) * speed;
  }

  @override
  double? get angularVelocity => rotationDirection * rotationSpeed * speed;
}

class ElementsFlowView extends StatefulWidget {
  final Widget child;
  final Size viewSize;
  final List<Sp3dObj> frontLayerElements;
  final List<Sp3dObj> backLayerElements;
  final int fps;
  final double minBrightness;
  final bool resetRandomX;
  const ElementsFlowView(
      {required this.child,
      required this.viewSize,
      required this.frontLayerElements,
      required this.backLayerElements,
      this.fps = 60,
      this.minBrightness = 0.80,
      this.resetRandomX = true,
      super.key});

  @override
  State<ElementsFlowView> createState() => _ElementsFlowViewState();
  void updateObjPosition(Sp3dObj obj) {
    if (obj.physics != null && obj.physics!.velocity != null) {
      obj.move(obj.physics!.velocity!);
      // reset position
      if (obj.getCenter().y < -1 * (viewSize.height / 8)) {
        if (resetRandomX) {
          final Sp3dV3D diff = Sp3dV3D(0, 0, 0) - obj.getCenter();
          obj.move(diff);
          obj.move(Sp3dV3D(viewSize.width * Random().nextDouble(),
              viewSize.height * 1.125, 0));
        } else {
          obj.move(Sp3dV3D(0, viewSize.height * 1.125, 0));
        }
      }
      // object rotation
      if (obj.physics!.rotateAxis != null &&
          obj.physics!.angularVelocity != null) {
        obj.rotateInPlace(
            obj.physics!.rotateAxis!, obj.physics!.angularVelocity!);
      }
    }
  }
}

class _ElementsFlowViewState extends State<ElementsFlowView> {
  late final Sp3dCamera _camera;
  Sp3dWorld? _backWorld;
  Sp3dWorld? _frontWorld;
  bool _worldLoaded = false;
  final ValueNotifier<int> _vn = ValueNotifier(0);
  late final Sp3dLight _light;

  /// FPS調整用
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _light = Sp3dLight(Sp3dV3D(0, 0, -1), minBrightness: widget.minBrightness);
    _camera = Sp3dOrthographicCamera(
        Sp3dV3D(widget.viewSize.width / 2, widget.viewSize.height / 2, 3000),
        6000);
    _timer =
        Timer.periodic(Duration(milliseconds: 1000 ~/ widget.fps), (Timer t) {
      for (Sp3dObj i in widget.frontLayerElements) {
        widget.updateObjPosition(i);
      }
      for (Sp3dObj i in widget.backLayerElements) {
        widget.updateObjPosition(i);
      }
      _vn.value += 1; // 状態の更新
    });
    _loadImage();
  }

  @override
  void dispose() {
    _vn.dispose();
    if (_timer != null) {
      if (_timer!.isActive) {
        _timer!.cancel();
      }
    }
    super.dispose();
  }

  void _loadImage() {
    _backWorld = Sp3dWorld(widget.backLayerElements);
    _frontWorld = Sp3dWorld(widget.frontLayerElements);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (mounted && _backWorld != null && _frontWorld != null) {
        List<Sp3dObj> backErrObjs = await _backWorld!.initImages();
        List<Sp3dObj> frontErrObjs = await _frontWorld!.initImages();
        if (backErrObjs.isNotEmpty) {
          debugPrint(
              "ElementsFlowView: Caught Sp3dMaterial error in backLayerElements. The image index is invalid or the image cannot be loaded.");
        }
        if (frontErrObjs.isNotEmpty) {
          debugPrint(
              "ElementsFlowView: Caught Sp3dMaterial Error in frontLayerElements. The image index is invalid or the image cannot be loaded.");
        }
        if (mounted) {
          setState(() {
            _worldLoaded = true;
          });
        }
      }
    });
  }

  List<Widget> _getStackChildren() {
    if (widget.backLayerElements.isEmpty &&
        widget.frontLayerElements.isNotEmpty) {
      return [
        widget.child,
        Sp3dRenderer(
          widget.viewSize,
          Sp3dV2D(widget.viewSize.width / 2, widget.viewSize.height / 2),
          _frontWorld!,
          _camera,
          _light,
          allowUserWorldRotation: false,
          allowUserWorldZoom: false,
          checkTouchObj: false,
          useUserGesture: false,
          vn: _vn,
        ),
      ];
    } else if (widget.backLayerElements.isNotEmpty &&
        widget.frontLayerElements.isEmpty) {
      return [
        Sp3dRenderer(
          widget.viewSize,
          Sp3dV2D(widget.viewSize.width / 2, widget.viewSize.height / 2),
          _backWorld!,
          _camera,
          _light,
          allowUserWorldRotation: false,
          allowUserWorldZoom: false,
          checkTouchObj: false,
          useUserGesture: false,
          vn: _vn,
        ),
        widget.child,
      ];
    } else {
      return [
        Sp3dRenderer(
          widget.viewSize,
          Sp3dV2D(widget.viewSize.width / 2, widget.viewSize.height / 2),
          _backWorld!,
          _camera,
          _light,
          allowUserWorldRotation: false,
          allowUserWorldZoom: false,
          checkTouchObj: false,
          useUserGesture: false,
          vn: _vn,
        ),
        widget.child,
        Sp3dRenderer(
          widget.viewSize,
          Sp3dV2D(widget.viewSize.width / 2, widget.viewSize.height / 2),
          _frontWorld!,
          _camera,
          _light,
          allowUserWorldRotation: false,
          allowUserWorldZoom: false,
          checkTouchObj: false,
          useUserGesture: false,
          vn: _vn,
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_worldLoaded && _backWorld != null && _frontWorld != null) {
      return Stack(children: _getStackChildren());
    } else {
      return const Center(child: CircularProgressIndicator());
    }
  }
}

class UtilImageTileCreator {
  static Sp3dMaterial _getImageMaterial(int imageIndex) {
    return Sp3dMaterial(Colors.white, true, 0, Colors.white,
        imageIndex: imageIndex);
  }

  static List<Sp3dV3D> _tileV3d(double w, double h, double zPosition) {
    final double startX = -w / 2;
    final double startY = h / 2;
    final double endX = w / 2;
    final double endY = -h / 2;
    return [
      Sp3dV3D(startX, startY, zPosition),
      Sp3dV3D(startX, endY, zPosition),
      Sp3dV3D(endX, endY, zPosition),
      Sp3dV3D(endX, startY, zPosition)
    ];
  }

  static Sp3dObj imageTile(
      double objSize, Uint8List frontImage, Uint8List backImage,
      {double zDistance = 0.0002}) {
    List<Sp3dV3D> front = _tileV3d(objSize, objSize, zDistance / 2);
    List<Sp3dV3D> back =
        _tileV3d(objSize, objSize, -1 * zDistance / 2).reversed.toList();
    List<Sp3dFragment> fragments = [];
    Sp3dFace frontFace = Sp3dFace(UtilSp3dList.getIndexes(front, 0), 0);
    Sp3dFace backFace =
        Sp3dFace(UtilSp3dList.getIndexes(back, front.length), 1);
    fragments.add(Sp3dFragment([frontFace, backFace]));
    front.addAll(back);
    return Sp3dObj(front, fragments,
        [_getImageMaterial(0), _getImageMaterial(1)], [frontImage, backImage]);
  }
}

// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:id_banc_mobile/feature/user_account/views/widgets/position_edge.dart';

class TakePhotoScreen extends StatefulWidget {
  const TakePhotoScreen({
    super.key,
    required this.camera,
    required this.title,
    required this.description,
    this.showExample = false,
    this.isLandscape = false,
  });

  final CameraDescription camera;
  final String title;
  final String description;
  final bool showExample;
  final bool isLandscape;

  @override
  State<TakePhotoScreen> createState() => _TakePhotoScreenState();
}

class _TakePhotoScreenState extends State<TakePhotoScreen> {
  late CameraDescription _camera;
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;

  bool _flashLightOn = false;

  @override
  void initState() {
    _camera = widget.camera;
    _controller = CameraController(_camera, ResolutionPreset.high);
    _initializeControllerFuture = _controller.initialize();
    super.initState();
  }

  void onViewFinderTap(TapDownDetails details, BoxConstraints constraints) {
    final offset = Offset(
      details.localPosition.dx / constraints.maxWidth,
      details.localPosition.dy / constraints.maxHeight,
    );
    _controller.setExposurePoint(offset);
    _controller.setFocusPoint(offset);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return FutureBuilder(
      future: _initializeControllerFuture,
      builder: (context, snapshot) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.96,
          child: Scaffold(
            appBar: CustomAppBar(
              hasLeading: true,
              // title: widget.title,
              bgColor: kContrastColor,
              titleColor: kWhite,
              leadingColor: kWhite,
            ),
            body: Container(
              height: size.height,
              width: size.width,
              color: kContrastColor,
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Text.rich(
                      TextSpan(
                        text: "Place the ",
                        style: TextStyle(
                          color: kWhite,
                          fontFamily: 'Rethink Sans',
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        children: [
                          TextSpan(
                            text: widget.title,
                            style: TextStyle(
                              color: kDocUploadTextColor,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          TextSpan(
                            text: "in the frame",
                            style: TextStyle(
                              color: kWhite,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  SizedBox(height: 24),
                  Expanded(
                    child: Stack(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: CameraPreview(
                            _controller,
                            child: LayoutBuilder(
                              builder: (BuildContext context,
                                  BoxConstraints constraints) {
                                return GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTapDown: (details) =>
                                      onViewFinderTap(details, constraints),
                                );
                              },
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: Center(
                            child: Container(
                              width: double.infinity,
                              height: widget.isLandscape ? 224 : null,
                              margin: widget.isLandscape
                                  ? EdgeInsets.symmetric(horizontal: 24)
                                  : EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  border: Border.all(color: kPrimaryColor)),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      PositionEdge(left: true, top: true),
                                      PositionEdge(right: true, top: true),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      PositionEdge(left: true, bottom: true),
                                      PositionEdge(right: true, bottom: true),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: AppText(
                      widget.description,
                      color: kBorderColor,
                      size: 15,
                      weight: FontWeight.w500,
                      align: TextAlign.center,
                    ),
                  ),
                  SizedBox(
                    height: 160,
                    width: size.width,
                    child: Row(
                      children: [
                        Expanded(child: SizedBox.shrink()),
                        Expanded(
                          child: Center(
                            child: GestureDetector(
                              onTap: takePicture,
                              child: Container(
                                width: 72,
                                height: 72,
                                padding: EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(width: 8, color: kWhite),
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: kWhite,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: GestureDetector(
                              onTap: _toggleFlashLight,
                              child: AnimatedContainer(
                                width: 40,
                                height: 40,
                                duration: Duration(milliseconds: 600),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color:
                                      _flashLightOn ? Colors.amber : kFlashBg,
                                ),
                                padding: EdgeInsets.all(3),
                                child: Center(
                                    child: SvgPicture.asset(SvgAssets.flash)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> takePicture() async {
    HapticFeedback.lightImpact();
    if (_controller.value.isTakingPicture) {
      // A capture is already pending, do nothing.
      return;
    }

    try {
      XFile file = await _controller.takePicture();
      app<AppNavigator>().pop(file);
    } on CameraException catch (e) {
      debugPrint('Error occured while taking picture: $e');
      return;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _toggleFlashLight() async {
    HapticFeedback.lightImpact();
    _flashLightOn = !_flashLightOn;
    final mode = _flashLightOn ? FlashMode.torch : FlashMode.off;
    await _controller.setFlashMode(mode);
    setState(() {});
  }
}

// ignore_for_file: prefer_const_constructors

import 'dart:convert';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/dto/login_response/user.dart';
import 'package:id_banc_mobile/core/handler/image_picker_handler.dart';
import 'package:id_banc_mobile/core/mixins/image_picker_mixin.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/widgets/liveness_verify_sheet.dart';
import 'package:logger/logger.dart';

class AccountLivenessCheckScreen extends StatefulWidget {
  const AccountLivenessCheckScreen({super.key});

  static const route = 'account_liveness_check_screen';

  @override
  State<AccountLivenessCheckScreen> createState() =>
      _AccountLivenessCheckScreenState();
}

class _AccountLivenessCheckScreenState extends State<AccountLivenessCheckScreen>
    with ImagePickerOptionsMixin {
  List<CameraDescription> _cameras = [];

  File? _selectedFile;
  bool _showSelectedFile = false;
  PickerOption? _pickerOption;

  late AuthenticationBloc _authBloc;
  UserAccount? _authUser;

  String _type = "";

  Future<void> _getAvailableCameras() async {
    _cameras = await availableCameras();
  }

  @override
  void initState() {
    _getAvailableCameras();
    _authBloc = context.read<AuthenticationBloc>();
    _authUser = _authBloc.state.userAccount;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "Liveness Check",
      ),
      body: BlocListener<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is LivenessCheckSuccessful) {
            // _authBloc.add(FetchAuthUser());
            MyApp.of(context)?.hideLoaderOverLay();
            waitAndExec(duration: Duration(milliseconds: 1000), () {
              app<AppNavigator>().pushNamed(LivenessVerifySheet.route);
            });
          }

          if (state is LivenessCheckError) {
            app<AppNavigator>().pop();
            app<MessageService>().showError(context, state.errMsg);
            // app<AppNavigator>().pop();
            // waitAndExec(duration: Duration(milliseconds: 400), () {});
          }
        },
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          child: Column(children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeadingText(
                    "You’re almost there!",
                  ),
                  SizedBox(height: 10),
                  AppText(
                    "Center your face in the frame and follow the "
                    "on screen instructions. Make sure it’s completed by "
                    "yourself, as the video will be stored securely and "
                    "only use to verify and protect your account.",
                    size: 15,
                    color: kDarkGreyTextColor,
                  ),
                  SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Align(
                      alignment: Alignment.center,
                      child: SvgPicture.asset(SvgAssets.livenessCheckTemplate),
                    ),
                  ),
                  AppText(
                    "Please Make Sure",
                    size: 16,
                    weight: FontWeight.w700,
                    color: kContrastColor,
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0, right: 10),
                        child: Container(
                          width: 6.0,
                          height: 6.0,
                          margin: EdgeInsets.symmetric(horizontal: 4.0),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle, color: kContrastColor),
                        ),
                      ),
                      Expanded(
                        child: AppText(
                          "Your face is well lit",
                          color: kDarkGreyTextColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0, right: 10),
                        child: Container(
                          width: 6.0,
                          height: 6.0,
                          margin: EdgeInsets.symmetric(horizontal: 4.0),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle, color: kContrastColor),
                        ),
                      ),
                      Expanded(
                        child: AppText(
                          "Remove anything that covers your face. Clear eyeglasses are acceptable.",
                          color: kDarkGreyTextColor,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: AppButton.elevated(
                      onTap: _pickAndProcessImage,
                      text: "Take Selfie",
                    ),
                  )
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Future<void> _pickAndProcessImage() async {
    setState(() => _pickerOption = PickerOption.camera);

    File? file;
    try {
      if (_cameras.isNotEmpty) {
        XFile? photo = await showCameraScreen(
          context: context,
          // camera: _cameras.first,
          description:
              "Keep your face within the oval and click the shutter button to take a selfie.",
          showExample: true,
          isLandscape: true,
        );

        if (photo == null) return;
        file = File(photo.path);
      }

      if (file != null) {
        setState(() => _selectedFile = file);
        // app<AppNavigator>().pushNamed(LivenessVerifySheet.route);
        _proceedToUpload();
      }
    } catch (e) {
      Logger().e(e);
      if (context.mounted) {
        app<MessageService>().showError(context, "Error processing image");
      }
    }
  }

  void _proceedToUpload() async {
    final imagePickerHandler = ImagePickerHandler();

    var identityDoc = await imagePickerHandler.resizeImage(_selectedFile!);

    final image = base64Encode(identityDoc);

    _authBloc.add(LivenessCheck(image, "livenessCheck"));
  }
}

// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:convert';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/dto/login_response/user.dart';
import 'package:id_banc_mobile/core/handler/file_picker_handler.dart';
import 'package:id_banc_mobile/core/handler/image_picker_handler.dart';
import 'package:id_banc_mobile/core/mixins/image_picker_mixin.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';
import 'package:id_banc_mobile/feature/user_account/views/widgets/photo_prrview_widget.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:logger/logger.dart';

class IdVerificationScreen extends StatefulWidget {
  const IdVerificationScreen({super.key, required this.idType});

  static const route = 'id_verification_screen';

  final String idType;

  @override
  State<IdVerificationScreen> createState() => _IdVerificationScreenState();
}

class _IdVerificationScreenState extends State<IdVerificationScreen>
    with ImagePickerOptionsMixin {
  List<CameraDescription> _cameras = [];

  File? _selectedFile;
  bool _showSelectedFile = false;
  PickerOption? _pickerOption;

  late AuthenticationBloc _authBloc;
  UserAccount? _authUser;

  String _type = "";

  @override
  void initState() {
    _getAvailableCameras();
    _authBloc = context.read<AuthenticationBloc>();
    _authUser = _authBloc.state.userAccount;

    _type = widget.idType;
    super.initState();
  }

  Future<void> _getAvailableCameras() async {
    _cameras = await availableCameras();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(hasLeading: true, title: "Document Verification"),
      body: BlocListener<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is UploadingIdentityDocument) {
            MyApp.of(context)?.showLoaderOverlay("Uploading Identity doc...");
          }

          // if (state is IdentityDocumentUploadSuccessful) {
          //   // _authBloc.add(FetchAuthUser());
          //   MyApp.of(context)?.hideLoaderOverLay();
          //   waitAndExec(duration: Duration(milliseconds: 1000), () {
          //     app<AppNavigator>().pop();
          //     showStatusUpdate(
          //       buttonTitle: "Continue",
          //       message:
          //           "Tap continue to start liveness check, these requires you to take a selfie.",
          //       title: "Document Uploaded",
          //       buttonTapped: successAction,
          //       context: context,
          //     );
          //   });
          // }

          if (state is IdentityDocumentUploadError) {
            MyApp.of(context)?.hideLoaderOverLay();
            app<MessageService>().showError(context, state.errMsg);
            // app<AppNavigator>().pop();
            // waitAndExec(duration: Duration(milliseconds: 400), () {});
          }
        },
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeadingText(
                          "Take a picture of both sides of your government issued ID Card",
                          size: 20,
                          align: TextAlign.start,
                        ),
                        SizedBox(height: 20),
                        AppText(
                          "Document Type",
                          size: 14,
                          weight: FontWeight.w500,
                          color: kDarkGreyTextColor,
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            CircularContainer(
                              asset: _type.value == "Driver License"
                                  ? SvgAssets.driverLicense
                                  : SvgAssets.internationPassport,
                              assetSize: 16,
                              color: kContrastColor,
                              size: 40,
                            ),
                            SizedBox(width: 5),
                            AppText(
                              _type.value == "Driver License"
                                  ? "Driver’s License"
                                  : "International Passport",
                              weight: FontWeight.w600,
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Divider(thickness: 20, color: kTabContainerColor),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeadingText("Please Make Sure", size: 16),
                        SizedBox(height: 20),
                        PhotoDetails(
                            photoInfo: "The photo is clear and not blurry"),
                        SizedBox(height: 20),
                        PhotoDetails(
                            photoInfo:
                                "There’s enough light to read the information"),
                        SizedBox(height: 20),
                        PhotoDetails(
                            photoInfo: "The whole document is visible"),
                        SizedBox(height: 20),
                        PhotoDetails(
                            photoInfo: "Nothing is covering the document"),
                        SizedBox(height: 20),
                        PhotoDetails(
                            photoInfo: "There’s no reflection on the document"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 24, right: 24, bottom: 32),
              child: AppButton.elevated(
                text: "Let’s get started",
                onTap: _pickAndProcessImage,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<File?> _pickAndProcessImage() async {
    PickerOption? pickerOption =
        await showImagePickerOption(context, includeFile: false);
    if (pickerOption == null) return null;

    if (!mounted) return null;

    File? file;
    try {
      if (pickerOption == PickerOption.camera && _cameras.isNotEmpty) {
        XFile? photo = await showCameraScreen2(
          context: context,
          camera: _cameras.first,
          title: _type.value == "Driver License"
              ? "Front of Passport Data Page "
              : "Front of ID Card ",
          description: "Make sure your passport data page is clear "
              "readable and up to date.",
          showExample: true,
          isLandscape: true,
        );

        if (photo == null) return null;
        file = File(photo.path);
      } else if (pickerOption == PickerOption.file) {
        PlatformFile? pickedFile = await FilePickerHandler().pickFile();
        if (pickedFile == null) return null;
        file = File(pickedFile.path!);
      } else {
        final imagePickerHandler = ImagePickerHandler();

        if (mounted) {
          var image = await imagePickerHandler.pickAndCropImage(context,
              source: pickerOption.value);
          if (image == null) return null;
          file = File(image.path);
        }
      }

      if (file != null) {
        setState(() => _selectedFile = file);
        // MyApp.of(context)?.showLoaderOverlay("Checking image quality...");
        if (_pickerOption != PickerOption.file) {
          // MyApp.of(context)?.showLoaderOverlay("Checking image quality...");
          // MyApp.of(context)?.hideLoaderOverLay();
          _previewPhoto(file);
        } else {
          setState(() => _showSelectedFile = true);
        }
      }
    } catch (e) {
      Logger().e(e);
      if (context.mounted) {
        app<MessageService>().showError(context, "Error processing image");
      }
    }
  }

  void _previewPhoto(File file) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return PhotoPreviewWidget(
          file: file,
          firstButtonTapped: _retakePhoto,
          secondButtonTapped: _submitPhoto,
        );
      },
    );
  }

  void _retakePhoto() {
    app<AppNavigator>().pop();
    _pickAndProcessImage();
  }

  void _submitPhoto() {
    // app<AppNavigator>().pop();
    _proceedToUpload();
  }

  void _proceedToUpload() async {
    File? pickedFile = await _pickAndProcessImage();
    if (pickedFile == null) return;
    setState(() => _selectedFile = pickedFile);

    // _authBloc.add(UploadDocument(_selectedFile));
  }

  successAction() =>
      app<AppNavigator>().pushNamedAndRemoveUntil(DashboardHome.route);

  showStatusUpdate({
    required final String title,
    required final String message,
    required final String buttonTitle,
    IconData icon = Icons.check,
    Color iconBgColor = kCircleColor,
    required VoidCallback buttonTapped,
    required BuildContext context,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(24),
          color: kWhite,
          child: Column(
            children: [
              Spacer(),
              StatusWidget(
                  color: iconBgColor,
                  icon: Icon(icon, color: kWhite, size: 36)),
              Padding(
                padding: EdgeInsets.only(top: 40, bottom: 12),
                child: HeadingText(title.value),
              ),
              AppText(
                message.value,
                size: 16,
                align: TextAlign.center,
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(bottom: 24.0),
                child: AppButton.elevated(
                  text: buttonTitle,
                  onTap: buttonTapped,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class PhotoDetails extends StatelessWidget {
  const PhotoDetails({super.key, required this.photoInfo});

  final String photoInfo;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 20, top: 10),
          child: Icon(Icons.circle, size: 7, color: Colors.black),
        ),
        SizedBox(width: 8),
        Expanded(
          child: AppText(photoInfo, color: kCircleColorBg),
        ),
      ],
    );
  }
}

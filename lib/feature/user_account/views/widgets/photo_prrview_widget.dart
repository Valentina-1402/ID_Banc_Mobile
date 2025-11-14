// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:id_banc_mobile/feature/user_account/views/document_upload/id_verification.dart';
import 'package:image_cropper/image_cropper.dart';

class PhotoPreviewWidget extends StatefulWidget {
  const PhotoPreviewWidget({
    Key? key,
    required this.file,
    required this.firstButtonTapped,
    required this.secondButtonTapped,
  }) : super(key: key);

  final File file;
  final VoidCallback firstButtonTapped;
  final VoidCallback secondButtonTapped;

  @override
  State<PhotoPreviewWidget> createState() => _PhotoPreviewWidgetState();
}

class _PhotoPreviewWidgetState extends State<PhotoPreviewWidget> {
  double? _imageWidth;
  double? _imageHeight;

  @override
  void initState() {
    _getImageSize();
    super.initState();
  }

  Future<void> _getImageSize() async {
    final Image image = Image.file(File(widget.file.path));
    final Completer<Size> completer = Completer<Size>();

    image.image.resolve(ImageConfiguration()).addListener(
      ImageStreamListener(
        (ImageInfo image, bool synchronousCall) {
          completer.complete(Size(
              image.image.width.toDouble(), image.image.height.toDouble()));
        },
      ),
    );

    final Size imageSize = await completer.future;
    setState(() {
      _imageWidth = imageSize.width;
      _imageHeight = imageSize.height;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kWhite,
      width: double.infinity,
      height: MediaQuery.sizeOf(context).height * 0.96,
      child: Scaffold(
        appBar: CustomAppBar(hasLeading: true),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                // height: _imageHeight, // Use the determined height
                // width: _imageWidth, // Use the determined width
                color: kContrastColor,
                margin: EdgeInsets.only(top: 16, bottom: 24),
                padding: EdgeInsets.symmetric(vertical: 35),
                child: SizedBox(
                    child:
                        Image.file(File(widget.file.path), fit: BoxFit.fill)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: HeadingText("Please Make Sure", size: 16),
              ),
              SizedBox(height: 20),
              PhotoDetails(photoInfo: "The photo is clear and not blurry"),
              SizedBox(height: 10),
              PhotoDetails(
                  photoInfo: "There’s enough light to read the information"),
              SizedBox(height: 10),
              PhotoDetails(photoInfo: "The whole document is visible"),
              SizedBox(height: 10),
              PhotoDetails(photoInfo: "Nothing is covering the document"),
              SizedBox(height: 10),
              PhotoDetails(photoInfo: "There’s no reflection on the document"),
              Padding(
                padding:
                    EdgeInsets.only(top: 10, bottom: 10, left: 24, right: 24),
                child: AppButton.outlined(
                  onTap: widget.firstButtonTapped,
                  text: "Retake Photo",
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 24, right: 24, bottom: 72),
                child: AppButton.elevated(
                  onTap: widget.secondButtonTapped,
                  text: "Continue",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

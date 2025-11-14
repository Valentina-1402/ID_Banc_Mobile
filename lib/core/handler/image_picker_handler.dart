import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

/// Wrapper Class for [ImagePicker]
/// Helps to pick and crop Image.
class ImagePickerHandler {
  XFile? selectedFile;
  late ImagePicker imagePicker;

  ImagePickerHandler() : imagePicker = ImagePicker();

  Future<CroppedFile?> pickAndCropImage(BuildContext context, {String source = "gallery"}) async {
    CroppedFile? croppedImage;
    if (source == "camera") {
      croppedImage = await takePicture().then((_) {
        if (context.owner != null) return cropSelectedImage(context);
        return null;
      });
    } else {
      croppedImage = await pickImage().then((_) {
        if (context.owner != null) return cropSelectedImage(context);
        return null;
      });
    }
    return croppedImage;
  }

  Future<void> takePicture() async {
    selectedFile = await imagePicker.pickImage(source: ImageSource.camera);
  }

  Future<void> pickImage() async {
    selectedFile = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
  }

  Future<void> retrieveLostData() async {
    final LostDataResponse response = await imagePicker.retrieveLostData();
    if (response.isEmpty) {
      return;
    }
    if (response.file != null) {
      selectedFile = response.file;
    }
  }

  Future<CroppedFile?> cropSelectedImage(BuildContext context) async {
    if (selectedFile != null) {
      List<CropAspectRatioPreset> list = [CropAspectRatioPreset.square];
      List<CropAspectRatioPreset> androidList = list + [CropAspectRatioPreset.original];
      List<CropAspectRatioPreset> iosList = list +
          [
            CropAspectRatioPreset.ratio5x3,
            CropAspectRatioPreset.ratio5x4,
            CropAspectRatioPreset.ratio7x5,
          ];

      CroppedFile? file = await ImageCropper().cropImage(
        sourcePath: selectedFile!.path,
        aspectRatioPresets: Platform.isAndroid ? androidList : iosList,
        compressQuality: 10,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Cropper',
            toolbarColor: Theme.of(context).colorScheme.primary,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
          ),
          IOSUiSettings(title: 'Cropper'),
        ],
      );

      return file;
    }
    return null;
  }

  Future<List<int>> resizeImage(File sourceImage) async {
    img.Image? imageTemp = img.decodeImage(sourceImage.readAsBytesSync());
    if (imageTemp == null) return [];
    img.Image resizedImg = img.copyResizeCropSquare(imageTemp, size: 150);
    return img.encodePng(resizedImg);
  }

  String getFileName(CroppedFile file) {
    var name = file.path.substring(file.path.lastIndexOf(r"/") + 1);
    return name.replaceRange(name.lastIndexOf(r"."), name.length, ".png");
  }
}

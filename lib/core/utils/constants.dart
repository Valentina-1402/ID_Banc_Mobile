import 'dart:io';

import 'package:flutter/material.dart';

final currency = Platform.isIOS ? "₦" : "\u20A6";
// const zero = "${currency}0.00";

/// The default border radius used throughout the app.
const kShapeBorder = RoundedRectangleBorder(
  borderRadius: kBorderRadius,
);
const kRadius = Radius.circular(12);
const kRadius2 = Radius.circular(24);
const kBorderRadius = BorderRadius.all(kRadius);
const kSharpBorderRadius = BorderRadius.all(Radius.circular(40));
const kBorderRadiusTop = BorderRadius.only(topLeft: kRadius, topRight: kRadius);
const kBorderRadiusBottom =
    BorderRadius.only(bottomLeft: kRadius, bottomRight: kRadius);

const dot = "\u2022";
const mediumDot = "\u25CF";
const bigDot = "\u2B24";

/// The default animation durations.
const kShortAnimationDuration = Duration(milliseconds: 300);
const kLongAnimationDuration = Duration(milliseconds: 600);

/// The default fonts.
const kFontFamily = 'Rethink Sans';

const kWhite = Colors.white;
const kBlack = Color(0x202020);
const kDropdownColor = Color.fromARGB(255, 253, 249, 249);
const kScreenBGColor = Color(0xFFE7E7E7);
const kPrimaryColor = Color.fromARGB(20, 20, 20, 1);
const kPrimaryColor2 = Color.fromRGBO(33, 113, 253, 1);

const kPrimaryColor3 = Color.fromRGBO(33, 113, 253, 0.08);
const kActiveColor = Color(0xFF37B2FF);
const kSecondaryColor = Color(0xFFD6EFFF);

const kSecondaryBlack = Color.fromRGBO(73, 73, 90, 1 );
const kDarkTextColor = Color(0xFF221D5E);
const kHomeTabItemColor = Color(0xFFF2F2FD);

const kSecondaryColorVariant = Color(0xFF676391);
const kContrastColor = Color(0xFF101010);

const kDeleteColor = Color.fromRGBO(253, 33, 33, 1);

const kIconInactive = Color.fromRGBO(154, 154, 173, 1);

const kBalanceBgShadowIcon = Color.fromRGBO(122, 122, 122, 0.04);

const kBoxBgShadowColor = Color.fromRGBO(0, 0, 0, 0.25);

const kIconTextColor = Color.fromRGBO(73, 73, 90, 1);

const kCardTextGreyColor = Color.fromRGBO(203, 203, 203, 1);

const kAmountGreenColor = Color.fromRGBO(200, 238, 213, 1);

const kAmountRedColor = Color.fromRGBO(253, 33, 33, 0.2);

const kBackButtonColor = Color.fromRGBO(62, 62, 62, 1);

const kCheckBoxColor = Color.fromRGBO(87, 95, 242, 1);
const kDarkGreyTextColor = Color.fromRGBO(82, 82, 82, 1);

const kAddNowColor = Color.fromRGBO(235, 241, 255, 1);

const kAddNowTextColor = Color.fromRGBO(33, 113, 253, 1);

const kDocUploadTextColor = Color.fromRGBO(81, 213, 255, 1);

const kGreyTextColor = Color.fromRGBO(52, 52, 52, 1);
const kSecondaryContrastColor = Color(0xFF0F0F0F);
const kStrokeColor = Color.fromRGBO(204, 207, 255, 0.56);
const kStrokeBorderColor = Color.fromRGBO(210, 210, 210, 0.25);

const kStrokeBorderColor2 = Color.fromRGBO(219, 219, 219, 0.25);

const kContainerShadowColor = Color.fromRGBO(182, 182, 182, 0.25);
const kBorderColor = Color.fromRGBO(225, 225, 225, 1);

const kBorderColor3 = Color.fromRGBO(235, 241, 255, 1);

const kLightGreyTextColor = Color.fromRGBO(97, 97, 97, 1);

const kGreySubColor = Color.fromRGBO(144, 144, 144, 1);

const kIconColor = Color.fromRGBO(154, 154, 173, 1);

const kCheckedOutColor = Color.fromRGBO(247, 247, 247, 1);

const kCheckInColor = Color.fromRGBO(226, 252, 240, 1);

const kDimGreyTextColor = Color.fromRGBO(255, 255, 255, 0.8);

const kCircleAssetColor = Color.fromRGBO(245, 245, 246, 1);

const kAmountCardColor = Color.fromRGBO(241, 245, 249, 1);

const kDimmerGreyColor = Color.fromRGBO(255, 255, 255, 1);

const kBorderColor2 = Color.fromRGBO(240, 240, 240, 1);

const kIdBalanceId1 = Color.fromRGBO(39, 39, 39, 1);
const kIdBalanceId2 = Color.fromRGBO(57, 96, 207, 1);

const kIdBalanceIdDarker2 = Color.fromRGBO(0, 0, 0, 0.2);

const kIdBalanceId3 = Color.fromRGBO(6, 147, 76, 1);

const kIdCardColor2 = Color.fromRGBO(59, 96, 227, 1);

const kEmptyCardColor = Color.fromRGBO(244, 244, 244, 1);
const kIdCardColor3 = Color.fromRGBO(0, 163, 82, 1);

const kVerificationColor = Color.fromRGBO(33, 113, 253, 1);
const kCircleGreyColor = Color.fromRGBO(205, 207, 212, 1);

const kPinColor = Color.fromRGBO(255, 255, 255, 1);

const kLightBlueColor = Color.fromRGBO(235, 241, 255, 1);

const kCircleColor = Color.fromRGBO(33, 113, 253, 1);

const kVeirifiedColor = Color.fromRGBO(59, 130, 253, 1);

const kCircleColorBg = Color.fromRGBO(73, 73, 90, 1);

const kCircleColor2 = Color.fromRGBO(73, 139, 252, 1);

const kCheckCircleColor = Color.fromRGBO(7, 191, 114, 1);

const kImageCircleColor = Color.fromRGBO(244, 244, 246, 10);

const kImageCircleColo2 = Color.fromRGBO(33, 113, 253, 0.08);

const kTabContainerColor = Color.fromRGBO(244, 244, 244, 1);
const kStrokeColor2 = Color.fromRGBO(232, 232, 232, 1);

const kDeepBlueColor = Color.fromRGBO(2, 90, 243, 1);

const kDividerColor = Color.fromRGBO(235, 235, 239, 1);

const kMutedForebg = Color.fromRGBO(100, 116, 139, 1);

const kMutedTabbg = Color.fromRGBO(241, 245, 249, 1);

const kWithdrawalColor = Color.fromRGBO(1, 143, 234, 1);

const kIdNameColor = Color.fromRGBO(143, 143, 143, 1);

const kIdNameColor2 = Color.fromRGBO(167, 185, 242, 1);

const kStepperColor = Color(0xFFF2F2F2);
const kFlashBg = Color(0xFF383838);
const kProfilePicColor = Color(0xFF575FF2);
const kShadowColor = Color.fromRGBO(194, 194, 194, 0.32);
const kIndicatorColor = Color(0xFF9490BB);
const kErrorColor = Color(0xFFFF4242);
const kFormFieldStrokeColor = Color.fromRGBO(232, 232, 232, 1);
const kHintStyleColor = Color.fromRGBO(144, 144, 144, 1);
const kSuccessColor = Color(0xFF4BA671);
const kDarkGreyColor = Color(0xFF3E3E3E);
const kGreenColor = Color(0xFF008F53);
const kLightGreenColor = Color(0xFF07BF72);
const kLightGreyColor = Color(0xFF626262);
const kOutlineShadowColor = Color(0xFFC5C5C5);
const kOffPrimaryColor = Color(0xFFEDF6FB);
const kTickColor = Color(0xFF8F8F8F);
const kCupertinoSwitchColor = Color.fromRGBO(91, 171, 10, 1);
const kBubbleGrey = Color(0xFFF0F0F0);
const kIconGrey = Color(0xFF8F8F8F);
const kPendingColor = Color(0xFFF8861D);
const kInfoColor = Color(0xFFC3FDE5);
const kInfoActionColor = Color(0xFF02844D);
const kDisabledColor = Color(0xFFD9D9D9);
const kSentColor = Color(0xFFD6FFE4);
const kPremiumColor = Color(0xFFE1FDF1);
const kOrangeAccentColor = Color(0xFFFFECEC);
const kOrangeLightAccentColor = Color(0xFFFEF4EA);

const String encryptionKey = "Crjb6Vsa9qzRdIEAg7WhM8JlTfFxBtGe";

const successCodes = <int, String>{
  200: "OK",
  201: "Created",
  202: "Accepted",
  203: "Non-Authoritative Information",
  204: "No Content",
  205: "Reset Content",
  206: "Partial Content",
  207: "Multi-Status",
  208: "Already Reported",
  226: "IM Used"
};

class IDBancStrings {
  // static String get naira {
  //   if (kIsWeb) return "\u20A6";
  //   if (Platform.isIOS) return "\u20A6";
  //   return "N";
  // }

  static const dot = "\u2022";
  static const mediumDot = "\u25CF";
  static const bigDot = "\u2B24";
}
